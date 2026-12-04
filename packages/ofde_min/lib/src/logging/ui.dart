part of 'base.dart';

final class OfPrintZoneFlutterUI extends OfPrintZone {
  OfPrintZoneFlutterUI()
    : super(
        penColor: _penColor,
        zoneName: 'Flutter UI',
        badge: '👁️',
      );

  static AnsiPen _penColor({required bool isBold}) =>
      AnsiPen()..cyan(bold: isBold);

  @override
  LogLevel get logLevel => LogLevel.debug;
}
