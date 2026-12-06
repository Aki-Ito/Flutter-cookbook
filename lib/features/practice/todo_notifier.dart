import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'todo.dart';

class TodoNotifier extends Notifier<List<ToDo>> {
  @override
  List<ToDo> build() {
    return [];
  }

  void addToDo(ToDo task) {
    //state.addするのではなく、state = のような形で再代入することによってRiverpodは変更を検知する
    //...と書くことで、既存のstateをコピーしている。,taskで新たにtaskをリストに追加する
    state = [...state, task];
  }

  void switchCompleted(ToDo task) {
    final index = state.indexWhere((t) => identical(task, t));
    if (index == -1) return;

    final current = state[index];
    final updated = ToDo(current.title, !current.isCompleted);
    final newList = [...state];
    newList[index] = updated;
    state = newList;
  }
}

final todoProvider = NotifierProvider<TodoNotifier, List<ToDo>>(TodoNotifier.new);