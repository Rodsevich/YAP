import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_flutter/core/db/pokedex_cache.dart';
import 'package:pokedex_flutter/features/pokedex/bloc/cubit.pokedex.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.model.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.repo.dart';

class _MockRepoPokedex extends Mock implements RepoPokedex {}

class _MockCachePokedex extends Mock implements CachePokedex {}

ModelPokemon _pokemon(int id) =>
    ModelPokemon(id: id, name: 'pokemon $id', imageUrl: 'https://pokemones.com/$id.png');

void main() {
  late _MockRepoPokedex repository;
  late _MockCachePokedex cache;

  setUp(() {
    repository = _MockRepoPokedex();
    cache = _MockCachePokedex();
    registerFallbackValue(<ModelPokemon>[]);
    registerFallbackValue(_pokemon(0));
  });

  group('CubitPokedex.loadFirstPage', () {
    blocTest<CubitPokedex, BlocStatePokedex>(
      'emits loading and the API data only when nothing is cached',
      setUp: () {
        when(() => cache.pokemons(offset: any(named: 'offset')))
            .thenAnswer((_) async => <ModelPokemon>[]);
        when(() => cache.savePokemons(any(), offset: any(named: 'offset')))
            .thenAnswer((_) async {});
        when(() => repository.fetchPokemons(offset: any(named: 'offset')))
            .thenAnswer((_) async => <ModelPokemon>[_pokemon(1), _pokemon(2)]);
      },
      build: () => CubitPokedex(repository: repository, cache: cache),
      act: (CubitPokedex cubit) => cubit.loadFirstPage(),
      expect: () => <Matcher>[isA<BlocStatePokedexLoading>(), isA<BlocStatePokedexLoaded>()],
      verify: (CubitPokedex cubit) {
        expect(cubit.state.pokemons, <ModelPokemon>[_pokemon(1), _pokemon(2)]);
        // A short page (< pokemonPageSize) marks the end of the list.
        expect(cubit.state.hasReachedEnd, isTrue);
      },
    );

    blocTest<CubitPokedex, BlocStatePokedex>(
      'emits loading, then the cached data, then the API data',
      setUp: () {
        when(() => cache.pokemons(offset: any(named: 'offset')))
            .thenAnswer((_) async => <ModelPokemon>[_pokemon(1)]);
        when(() => cache.savePokemons(any(), offset: any(named: 'offset')))
            .thenAnswer((_) async {});
        when(() => repository.fetchPokemons(offset: any(named: 'offset')))
            .thenAnswer((_) async => <ModelPokemon>[_pokemon(2), _pokemon(3)]);
      },
      build: () => CubitPokedex(repository: repository, cache: cache),
      act: (CubitPokedex cubit) => cubit.loadFirstPage(),
      expect: () => <Matcher>[
        isA<BlocStatePokedexLoading>(),
        isA<BlocStatePokedexLoaded>(),
        isA<BlocStatePokedexLoaded>(),
      ],
      verify: (CubitPokedex cubit) {
        // The cached pokemon (1) is on screen first; the API page (2, 3)
        // merges on top of it.
        expect(cubit.state.pokemons, <ModelPokemon>[_pokemon(1), _pokemon(2), _pokemon(3)]);
        expect(cubit.state.hasReachedEnd, isTrue);
      },
    );

    blocTest<CubitPokedex, BlocStatePokedex>(
      'emits an error when the API fails and the cache is empty',
      setUp: () {
        when(() => cache.pokemons(offset: any(named: 'offset')))
            .thenAnswer((_) async => <ModelPokemon>[]);
        when(() => repository.fetchPokemons(offset: any(named: 'offset')))
            .thenThrow(Exception('offline'));
      },
      build: () => CubitPokedex(repository: repository, cache: cache),
      act: (CubitPokedex cubit) => cubit.loadFirstPage(),
      expect: () => <Matcher>[isA<BlocStatePokedexLoading>(), isA<BlocStatePokedexError>()],
    );

    blocTest<CubitPokedex, BlocStatePokedex>(
      'keeps the cached list when the API fails offline',
      setUp: () {
        when(() => cache.pokemons(offset: any(named: 'offset')))
            .thenAnswer((_) async => <ModelPokemon>[_pokemon(1)]);
        when(() => repository.fetchPokemons(offset: any(named: 'offset')))
            .thenThrow(Exception('offline'));
      },
      build: () => CubitPokedex(repository: repository, cache: cache),
      act: (CubitPokedex cubit) => cubit.loadFirstPage(),
      expect: () => <Matcher>[
        isA<BlocStatePokedexLoading>(),
        isA<BlocStatePokedexLoaded>(),
        isA<BlocStatePokedexLoaded>(),
      ],
      verify: (CubitPokedex cubit) {
        // The cached pokemon survives the failed refresh.
        expect(cubit.state.pokemons.length, 1);
        expect(cubit.state.hasReachedEnd, isTrue);
      },
    );
  });

  group('CubitPokedex.loadNextPage', () {
    blocTest<CubitPokedex, BlocStatePokedex>(
      'appends the next page to the current list',
      setUp: () {
        int call = 0;
        when(() => cache.pokemons(offset: 0)).thenAnswer((_) async => <ModelPokemon>[_pokemon(1)]);
        when(() => cache.savePokemons(any(), offset: any(named: 'offset')))
            .thenAnswer((_) async {});
        when(() => repository.fetchPokemons(offset: any(named: 'offset'))).thenAnswer((_) async {
          call++;
          // First call: a full page (20 items) so the list is not "ended";
          // second call: one more item.
          return call == 1
              ? List<ModelPokemon>.generate(kPokemonPageSize, (int i) => _pokemon(i + 1))
              : <ModelPokemon>[_pokemon(kPokemonPageSize + 1)];
        });
      },
      build: () => CubitPokedex(repository: repository, cache: cache),
      act: (CubitPokedex cubit) async {
        await cubit.loadFirstPage();
        await cubit.loadNextPage();
      },
      verify: (CubitPokedex cubit) {
        expect(cubit.state.pokemons.length, kPokemonPageSize + 1);
        expect(cubit.state.pokemons.last.id, kPokemonPageSize + 1);
      },
    );
  });

  group('CubitPokedex.loadDetail', () {
    blocTest<CubitPokedex, BlocStatePokedex>(
      'emits the cached detail first and the fresh one second',
      setUp: () {
        when(() => cache.pokemonDetail(1)).thenAnswer((_) async => _pokemon(1));
        when(() => cache.savePokemonDetail(any(), any())).thenAnswer((_) async {});
        when(() => repository.fetchPokemonDetail(1)).thenAnswer((_) async => _pokemon(1));
      },
      build: () => CubitPokedex(repository: repository, cache: cache),
      act: (CubitPokedex cubit) => cubit.loadDetail(1),
      expect: () => <Matcher>[
        isA<BlocStatePokedexLoading>(),
        // The fresh fetch dedupes against the cached emit (Equatable),
        // so only one DetailLoaded reaches the UI.
        isA<BlocStatePokedexDetailLoaded>(),
      ],
    );
  });
}
