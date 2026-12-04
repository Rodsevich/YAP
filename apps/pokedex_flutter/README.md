# Pokedex Flutter

Pokédex built with Flutter + PokéAPI v2, following the OFDE architecture
(feature-first, `OfPage`/`OfView` responsive pages, Drift persistence,
flutter_bloc state management).

## Features

- **Pokemon list** (`/pokemon`): paginated grid (infinite scroll), with
  loading / error / empty states, name, pokedex number and thumbnail.
- **Pokemon detail** (`/pokemon/:id`): artwork, types, height/weight and base
  stats, from `GET /pokemon/{id}`.
- **Online/offline**: every fetched page and detail is persisted in Drift; on
  startup the cached data is emitted instantly and the API refresh follows.
  With no network, the app renders what was previously persisted.
- **Cubit** (`flutter_bloc`) for state management.
- **Responsive**: mobile (1-column list) and desktop/tablet (4-column grid)
  layouts; detail is single-column on phones and two-pane on wide screens.
  Landscape is supported on all platforms.
- Runs on **iOS, Android and Flutter Web (Chrome)**.

## Running

### Flutter Web (Chrome)

```sh
flutter run -t lib/main.dart -d chrome
```

> The first run needs network access: Drift's web build fetches `sqlite3.wasm`
> / `drift_worker.js` (already committed under `web/`).

### Android / iOS

```sh
flutter run                                  # debug, default device
flutter run --flavor dev -t lib/main.dart    # dev flavor
flutter run --flavor prod -t lib/main.dart   # prod flavor
```

### Tests

```sh
flutter test                 # unit tests (cubit)
flutter analyze              # static analysis
```

## Architecture

```
lib/
├── app/            # router (auto_route), global widget keys, app root
├── core/           # page/view/scaffold bases, drift database, bloc bases
├── components/     # shared widgets (scaffold, icon action)
└── features/pokemon/
    ├── pokemon.entity.dart      # data-layer value objects
    ├── pokemon.model.dart       # UI value objects
    ├── pokemon.mappr.dart       # auto_mappr entity → model
    ├── pokemon.repo.dart        # PokéAPI + Drift cache (only data door)
    ├── pokemon_list.route.dart  # list page (mobile + desktop views)
    ├── pokemon_detail.route.dart# detail page (mobile + desktop views)
    └── bloc/cubit.pokemon.dart  # Cubit + sealed states
```

## Mandatory questions

### Arquitectura y escalabilidad

**Arquitectura elegida:** feature-first con separación en tres capas por
archivo-contrato (`*.entity.dart` → datos, `*.model.dart` → UI,
`*.repo.dart` → única puerta de datos, `*.mappr.dart` → mapeo), y un Cubit por
feature como único dueño del estado. El framework OFDE aporta las bases
(`OfPage`/`OfView` para responsive declarativo por breakpoint, bases de blocs y
repos, theming serializable).

Nota: mi arquitectura es con BLoC, se pierden algunas cositas copadas por usar el cubit, si quieren lo hablamos 😉

**Por qué escala a un producto real (incluyendo Web):**

- Cada feature es autocontenida: agregar "teams" o "moves" es copiar el
  patrón, sin tocar features existentes. Las capas solo se conocen por sus
  Modelos que vienen de los repos (`RepoPokemon`), así que la fuente de datos puede cambiarse (REST → GraphQL → Serverpod) sin tocar presentación.
- El responsive no es un `LayoutBuilder` suelto por pantalla: cada página
  declara sus vistas (`DpViewMobile`/`DpViewDesktop`) y mi framework elige por
  ancho. Agregar un breakpoint tablet es declarar una vista más sencillamente.
- Drift es la mejor BD de Flutter: corre en iOS/Android (sqlite3 nativo) y Web (sqlite3 compilado a WASM) con la misma API: la capa de caché no sabe en qué plataforma está. Con planes a que sea aun mejor cuando el equipo libere nuevas features que el maintainer está trackeando activamente.

### Trade-offs del timebox de 1 día

1. **`pokeapi` (pub.dev) en vez de Dio directo:** el paquete resuelve
   serialización de los ~40 endpoints, pero su `getObject` hace 2 requests
   (lista + detalle) y su `getObjectList` dispara N requests por página. Para
   el listado usé `getCommonList` (1 request) y resolví las imágenes con la
   URL determinista del CDN de sprites — el punto del ejercicio. Tamnbién lo hice con mi arquitectura con auto_mappr y entities así se entiende cómo la uso.
2. **Caché sin TTL ni invalidación activa:** PokéAPI es estática en la
   práctica; guardo `cachedAt` xq es la buena práctica, para implementar TTL después, pero siempre eñ cubit sobrescribe lo cacheado asi q no sería necesario hacerlo nunca sienod honsto.
3. **Detalle sin flavour text:** requeriría un segundo endpoint
   (`/pokemon-species/{id}`); lo dejé fuera por timebox.
4. **Sin búsqueda/filtro:** el enunciado no lo pide pero es una pokedex recontra inutil sin eso.
5. **Tests concentrados en el Cubit y Web** (la lógica de estado es lo más barato
   de testearz); lo demás de pulimiento fue manual sobre web (que es lo que más falla, no probé en simuladores manualmente: se lo delegué a la IA)

### Gestión de estado y side-effects

Flujo **UI → estado → datos**:

1. La UI llama métodos del Cubit (`loadFirstPage()`, `loadNextPage()`,
   `loadDetail(id)`) — nunca toca el repo directamente ni conoce Drift.
2. El Cubit emite estados inmutables sellados (`BlocStatePokemon*`) y orquesta
   el orden caché→API; guarda flags internos (`_isLoadingPage`,
   `_hasReachedEnd`) para evitar side-effects duplicados por scroll.
3. El repo (`RepoPokemon`) es la única capa que habla con PokéAPI y Drift, y
   devuelve **modelos**, nunca tipos de transporte ni filas SQL.

**Cómo se evita el acoplamiento:** la UI depende del Cubit y de
`ModelPokemon`; el Cubit depende de `RepoPokemon`; el repo concreto
depende de entidades y del SDK de PokéAPI. Cada capa puede reemplazarse sin
que las demás lo noten (los tests del Cubit mockean la interfaz, no la clase).

### Offline y caché

**Qué guardo:** en Drift (sqlite3 nativo / WASM en web):

- `cached_pokemons`: id, nombre, url de imagen y `page_offset` de cada página
  del listado (el thumbnail se resuelve del número de Pokédex, sin requests).
- `cached_pokemon_details`: el JSON del detalle (`/pokemon/{id}`) por id.

**Estrategia de emisión:** `loadFirstPage` emite primero lo que hay en caché
(instantáneo, funciona offline) y después el resultado fresco de la API
(segundo emit). Igual el detalle: caché → API.

**Versionado/invalidación:** el schema de Drift está en `schemaVersion: 2` con
migración aditiva (`onUpgrade` crea las tablas nuevas). Cada fila lleva
`cachedAt` (epoch ms) para implementar TTL/invalidación futura. Hoy la
invalidación es implícita: PokéAPI es inmutable, y cada fetch exitoso
sobrescribe su página/detalle.

**Conflictos cacheado vs remoto:** el dato remoto siempre gana
(last-write-wins) — se persiste y se emite después del cacheado. Si la red
falla, el cacheado permanece en pantalla y el error solo se muestra cuando no
hay nada que mostrar.

### Flutter Web

**Decisiones:**

- **Responsive real, no `MediaQuery` ad-hoc:** las páginas declaran vistas por
  breakpoint y `OfPage` elige según el ancho de ventana; en Chrome redimensionar
  cambia de layout (1-2 columnas ↔ 4 columnas) sin recargar. (fijense la lógica, está buena con mi paquete ;-))
- **Navegación por URL:** `auto_route` genera rutas reales (`/pokemon/25`),
  deep-linkable y con back/forward del browser funcionando.
- **Performance:** `GridView.builder` (lazy), imágenes con `errorBuilder`,
  tree-shaking de iconos verificado en el build; Drift corre en un Web Worker
  (drift_worker.js) para no bloquear el hilo de UI.
- **Interacción tipo desktop:** Material 3 con hover/tap unificados vía
  `InkWell`; scroll infinito con mouse wheel y teclado funciona igual que el
  touch.

**Limitaciones anticipadas y mitigación:**

- *CORS:* PokéAPI y el CDN de sprites permiten CORS, así que no hizo falta
  proxy. Una API real lo bloquearía. El fix es tener ownership del servidor y configurarle CORS... O nuestro propio servidor/middleware, q serría lo mejor.
- *sqlite3 WASM:* requiere servir `sqlite3.wasm`/`drift_worker.js` desde el
  mismo origen — están en `web/`; el CI debería verificarlos tras cada
  actualización de Drift.
- *SEO/first paint:* Flutter Web dibuja en canvas; para SEO real haría SSR o
  una landing estática... O su propia implementación con Jaspr (recontra out os scope)

### Calidad: 3 decisiones de código limpio

1. **Un solo tipo por contrato de capa** — `pokemon.model.dart` define lo que
   la UI renderiza y `ModelPokemon.idLabel` centraliza el formato `#001`; la
   UI nunca formatea ids sueltos.
2. **Keys de test centralizadas:** ningún widget usa `ValueKey` inline; todos
   vienen de `lib/app/keys.dart`
   (`Keys.pagePokemonListListTilePokemon`), así los tests de integración no
   acoplan a strings.
3. **Estados sellados con copy-constructor:** `BlocStatePokemon.from(state, …)`
   es lo q mejor me funciono siempre... hace imposible "perder" la lista al emitir un loading x ejemplo y es recontra SOLID con las class modifiers de Dart.

### Testing

**Qué testeé y por qué:** La app manualmente y en código el Cubit (`test/cubit.pokemon_test.dart`, 5 tests). Mockeando `RepoPokemon` los tests son
deterministas y no tocan red ni base de datos.

**Prioridad si hubiera más tiempo:**

1. **Repo con Drift in-memory** (`AppDatabase(inMemoryExecutor)`): probaría
   que `fetchPokemons` persiste y que `getCachedPokemons` devuelve lo
   cacheado — asegura el contrato offline completo.
2. **Widget test del listado**: estados loading/error/empty y que el tap
   navega al detalle.
3. **Integration test** del flujo listado→detalle con `integration_test`
   (ya existe un esqueleto en `integration_test/`).
4. **End to end**: Confieso que lo intenté,d ejé agentes corriéndolo en background y funcionó mas o menos en un simulador de iOS pero no en web. No me dio el tiempo para dejarlo bien (igual pusheo con lo q dejaron los agentes para retomarlo después).

### Git

Normalmente uso conventional Commits con scope del área tocada, un commit por cambio cohesivo para que cada diff sea reviewable en isolation y revertible fácilmente y branches relacionadas con el ticket.

### Pendientes (priorizados)
0. **Implementación de features out-of.the-box faltantes*+: Error handling, theming, etc lo scaffoldeé con algo de mi paquete pero no tuve tiempo de implementarlo bien. (q sea web me comió mucho hacerlo andar con drift)
1. **Búsqueda/filtro por nombre y tipo** — un `filter` en el Cubit + campo en
   el AppBar; con la lista ya en memoria es barato... Como tambiebn una query con todos los nombres a secas para pre-poblar la BD o la memoria
2. **Flavor URLs** — Usar las URLS de los flavors para:
  - dev: levantar un servidor local en :8080 con mocks hechos en .json (para hacer q devuelva errores de conexion, delays, etc. para meterle error handling extensivo y demás.)
  - stg: hacer un servidor que funcione de middleware con el de pokeapi
  - prod:  usar la URL de pokeapi directamete
3. **TTL de caché** — comparar `cachedAt` contra una duración máxima en
   `getCachedPokemons` y refrescar en background si expiró.
4. **Paginación clásica opcional** — botones prev/next además del scroll
   infinito, útil en desktop.
5. **Tests de widget + CI** — golden tests de las dos vistas y pipeline que
   corra `flutter analyze && flutter test` en cada MR.
6. **Mejor UI**: No hace falta que diga toooodo lo q se puede mejorar de este POC 🫠
7. **Más features**: evoluconar los pokemones, pelear, hacer tu equipo de 6, búques por parámetros como peso, altura, hp, etc, etc, ETC...
