import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'todo.dart';
import 'todo_notifier.dart';

class TodoPage extends HookConsumerWidget {

  const TodoPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final todos = ref.watch(todoProvider);
    final notifier = ref.read(todoProvider.notifier);
    final textController = useTextEditingController(text: '');
    
    return Scaffold(
      body: Column(children: [
        Row(children: [
          Expanded(child: TextField(
             controller: textController,
          )),
          TextButton(
            onPressed: () {
              if (textController.text.isEmpty) return;
                final text = textController.text;
                final newToDo = ToDo(text, false);
                notifier.addToDo(newToDo);
                textController.clear();
            },
            child: const Text('登録'),
          ),
        ])
      ],)
    );
  }
}

