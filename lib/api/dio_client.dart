import 'package:dio/dio.dart';

final dio = Dio(
  BaseOptions(
    headers: {
      'User-Agent':
          'Mozilla/5.0 (Linux; Android 13; SM-G991B) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36',
      'Accept': '*/*',
      'Accept-Language': 'en-US,en;q=0.9',
    },
  ),
);
