// SOP Reference: 21-logging-and-analytics.md
//
// Centralized logger. Never use print() directly.

import 'package:logger/logger.dart';

final appLogger = Logger(
  printer: PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 5,
    lineLength: 80,
    colors: true,
    printEmojis: true,
  ),
);
