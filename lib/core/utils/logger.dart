import 'package:flutter/foundation.dart';

void logd(Object? msg) {
  if (kDebugMode) debugPrint('[DBG] $msg');
}
