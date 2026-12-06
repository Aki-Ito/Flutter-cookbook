import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../shared/http/dio_provider.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: Center(
            child: Consumer(
              builder: (context, ref, _) => ElevatedButton(
                onPressed: () async {
                  final dio = ref.read(dioProvider);
                  try {
                    final res = await dio.post(
                      '/api/users',
                      data: {
                        'email': 'test${DateTime.now().millisecondsSinceEpoch}@example.com',
                        'password': 'abcd1234',
                      },
                    );
                    debugPrint('成功: ${res.statusCode} ${res.data}');
                  } on DioException catch (e) {
                    debugPrint('失敗: ${e.response?.statusCode} ${e.response?.data}');
                  }
                },
                child: const Text('登録テスト'),
              ),
            ),
          ),
        ),
      ),
    ],
  );
});