part of 'base.dart';

final class OfPrintZoneBloc<E, S> extends OfPrintZone {
  OfPrintZoneBloc({required Bloc<E, S> bloc, required Type eventType})
    : super(
        penColor: _penColor,
        zoneName: '${bloc.runtimeType} - $eventType',
        badge: bloc is OfBlocGlobal ? '🟦' : '🟫',
      );

  static AnsiPen _penColor({required bool isBold}) =>
      AnsiPen()..blue(bold: isBold);

  @override
  LogLevel get logLevel => LogLevel.debug;
}
