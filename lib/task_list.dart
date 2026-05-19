
import 'package:flutter/material.dart';
import 'package:taskmanager/model/task.dart';
import 'package:taskmanager/task_item.dart';

class TasksList extends StatelessWidget {
  const TasksList({ super.key ,
   required this.tasks,
   required this.OnremoveTask,});
  final List<Task> tasks;

final void Function(Task expense) OnremoveTask;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount:tasks.length,
      itemBuilder: (ctx,index) =>Dismissible
      (key: ValueKey(TasksItem(tasks[index])),
      background: Container(
        color: Theme.of(context).colorScheme.error,
        margin: EdgeInsets.symmetric(horizontal: 
        Theme.of(context).cardTheme.margin!.horizontal,
      ))
      ,onDismissed: (direction) {OnremoveTask(tasks[index]);},
       child: TasksItem(tasks[index])) ,
      );

    
  }

}