
import 'package:intl/intl.dart';


final formatter = DateFormat.yMd();

class Task{
  Task({
    required this.title,
    required this.description,
    required this.date,

  });

final String title;
final String description;
final DateTime date;

String get formattedDate{
  return formatter.format(date);

}

}