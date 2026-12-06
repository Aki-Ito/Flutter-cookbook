import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'router/app_router.dart';

// Riverpodの状態を支えて、かつHooksも使えるWidget。
class App extends HookConsumerWidget {
    const App({super.key});
    // refでRiverpodの状態を使えるようになる
    @override
    Widget build(BuildContext context, WidgetRef ref) {
        // ルータの状態取得する
        // watchにするとルータが変わったときに画面が自動で作り直される
        final router = ref.watch(appRouterProvider);
        // 画面の遷移をgo_routerに任せるためのアプリの最上位
        return MaterialApp.router(
            title: "Flutter Cookbook",
            // どのルータを使うのか指定
            routerConfig: router
        );
    }
}