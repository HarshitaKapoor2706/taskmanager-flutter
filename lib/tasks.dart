
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:taskmanager/model/task.dart';
import 'package:taskmanager/task_list.dart';
import 'package:taskmanager/new_task.dart';
import 'package:flutter/material.dart';
import 'package:taskmanager/main.dart';

class Tasks extends StatefulWidget {
  const Tasks({super.key});

  @override
  State<Tasks> createState() {
    return _TasksState();
  }
}

class _TasksState extends State<Tasks> {
  final List<Task> _registeredtask = [
    Task(
      title: 'Flutter Course',
      description: 'Completer this course in 3days',
      date: DateTime.now(),
    
    ),
    Task(
      title: 'Cinema',
      description: 'watch movie with friends tomorrow',
      date: DateTime.now(),
      
    ),
  ];

  void _tasksAddButton() {
    showModalBottomSheet(
      isScrollControlled: true,
      useSafeArea: true,
      context: context,
      
      builder: (ctx) =>
     
      
    
        NewTask(OnAddTask: _addTask),
    
    
    );
  }

  void _addTask(Task task) {
    setState(() {
      _registeredtask.add(task);
    });
  }

  void onRemoveTask(Task task) {
    final taskIndex = _registeredtask.indexOf(task);
    setState(() {
      _registeredtask.remove(task);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Task Deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _registeredtask.insert(taskIndex, task);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    Widget mainContent = const Center(
      child: Text('No tasks found. Start adding some!'),
    );

    if (_registeredtask.isNotEmpty) {
      mainContent = TasksList(
        tasks: _registeredtask,
        OnremoveTask: onRemoveTask,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Manager'),
       actions: [
  IconButton(
    icon: const Icon(Icons.add),

    onPressed: () async {
      final selected = await showMenu(
        context: context,

        position: const RelativeRect.fromLTRB(
          1000,
          80,
          0,
          0,
        ),

        items: [
          PopupMenuItem(
            value: 'new_task',
            child: Text('New Task',
            style: Theme.of(context).textTheme.titleMedium,
            ),
          ),

          PopupMenuItem(
            value: 'logout',
            child: Text('Logout',
             style: Theme.of(context).textTheme.titleMedium,),
          ),
        ],
      );

      if (selected == 'new_task') {
        return  _tasksAddButton();
      }

      if (selected == 'logout') {
        FirebaseAuth.instance.signOut();
      }
    },
  ),
],
      ),
      body: width < 600
          ? Column(
              children: [
           
                Expanded(child: mainContent),
              ],
            )
          : Row(
              children: [
               
                Expanded(child: mainContent),
              ],
            ),
    );
  }
}