import 'package:taskmanager/main.dart';
import 'package:flutter/material.dart';
import 'package:taskmanager/model/task.dart';
import 'package:intl/intl.dart';

final formatter = DateFormat.yMd();

class NewTask extends StatefulWidget {
  const NewTask({super.key, required this.OnAddTask});
  final void Function(Task task) OnAddTask;

  @override
  State<StatefulWidget> createState() {
    return _NewTaskState();
  }
}

class _NewTaskState extends State<NewTask> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime? selecteddate;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _presentdatepicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final presentdate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: now,
    );
    setState(() {
      selecteddate = presentdate;
    });
  }

  void _submitTaskData() {
    if (_titleController.text.trim().isEmpty ||
        _descriptionController.text.trim().isEmpty ||
        selecteddate == null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Invalid Input'),
          content: const Text('Please make sure valid entries were entered'),
          actions: [
            TextButton(
              onPressed: () { Navigator.pop(ctx); },
              child: Text('Close'),
            )
          ],
        ),
      );
      return;
    }

    widget.OnAddTask(Task(
      title: _titleController.text,
      date: selecteddate!,
      description: _descriptionController.text,
    ));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final keyboardspace = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 30, 16, keyboardspace + 35),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title field
            TextField(
              style: TextStyle(color: kcolorScheme.onPrimaryContainer),
              controller: _titleController,
              maxLength: 50,
              decoration: InputDecoration(label: Text('Title')),
            ),

            const SizedBox(height: 6),

            // Description field
            TextField(
              style: TextStyle(color: kcolorScheme.onPrimaryContainer),
              controller: _descriptionController,
              maxLength: 200,
             
              decoration: InputDecoration(label: Text('Description')),
            ),

            const SizedBox(height: 6),

            // Date row + buttons
            Row(
              children: [
                // Date picker
                Row(
                  children: [
                    Text(
                      selecteddate == null
                          ? 'No date selected'
                          : formatter.format(selecteddate!),
                      style: TextStyle(color: kcolorScheme.onPrimaryContainer),
                    ),
                    IconButton(
                      onPressed: _presentdatepicker,
                      icon: const Icon(Icons.calendar_month),
                    ),
                  ],
                ),

                const Spacer(),

                // Cancel + Save buttons
                TextButton(
                  onPressed: () { Navigator.pop(context); },
                  child: Text(
                    'Cancel',
                    style: TextStyle(color: kcolorScheme.onPrimaryContainer),
                  ),
                ),
                ElevatedButton(
                  onPressed: _submitTaskData,
                  child: Text(
                    'Save Task',
                    style: TextStyle(color: kcolorScheme.primaryFixedDim),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}