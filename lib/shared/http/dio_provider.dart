import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/constants/api_constants.dart';

// Dioを1つだけ作って、アプリ全体で使い回すための仕組み。
final dioProvider = Provider<Dio>((ref) {
    return Dio(
      // 全てのリクエストに共通する設定
      BaseOptions(baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      )
    );
  }
);