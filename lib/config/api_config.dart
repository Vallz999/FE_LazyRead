import 'package:flutter/foundation.dart';

class ApiConfig {
  static const String _webBaseUrl = 'http://localhost:3000/api';
  static const String _androidBaseUrl = 'http://192.168.1.3:3000/api';

  static String get baseUrl {
    if (kIsWeb) {
      return _webBaseUrl;
    }
    return _androidBaseUrl;
  }
}
