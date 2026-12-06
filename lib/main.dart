import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app.dart';

void main() {
  // ProviderScopeで囲んだなかのWidgetだけが、Riverpodの状態(Provider)を使える
  // runAppでFlutterのアプリを起動する
  runApp(const ProviderScope(child: App()));
}
