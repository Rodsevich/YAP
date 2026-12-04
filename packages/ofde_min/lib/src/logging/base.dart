import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ofde/ofde.dart';

part 'bloc.dart';
part 'dio.dart';
part 'ui.dart';

late EasyPrint easyPrint;

sealed class OfPrintZone extends PrintZone {
  OfPrintZone({
    required super.zoneName,
    required super.badge,
    required super.penColor,
    super.functionName,
    super.location,
    super.logLevel,
  });
}
