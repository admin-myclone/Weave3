import 'package:logger/logger.dart';

enum PrettyPrintLevel {
  succinctPrinter,
  moderatePrinter,
  detailedPrinter,
  highlyDetailedPrinter,
}

extension PrettyPrinterEnumsExtension on PrettyPrintLevel {
  LogPrinter get getPrinter {
    switch (this) {
      case PrettyPrintLevel.succinctPrinter:
        return SimplePrinter(printTime: true, colors: false);

      case PrettyPrintLevel.moderatePrinter:
        return PrettyPrinter(
          methodCount: 1,
          printEmojis: false,
          colors: false,
        );
      case PrettyPrintLevel.detailedPrinter:
        return PrettyPrinter(
          methodCount: 3,
          printEmojis: false,
          colors: false,
        );
      case PrettyPrintLevel.highlyDetailedPrinter:
        return PrettyPrinter(
          methodCount: 8,
          printEmojis: false,
          colors: false,
        );
    }
  }

  String get getLabel {
    switch (this) {
      case PrettyPrintLevel.succinctPrinter:
        return 'Succinct';
      case PrettyPrintLevel.moderatePrinter:
        return 'Moderate (Lv 1)';
      case PrettyPrintLevel.detailedPrinter:
        return 'Detailed (Lv 3)';
      case PrettyPrintLevel.highlyDetailedPrinter:
        return 'Highly Detailed (Lv 8)';
    }
  }
}
