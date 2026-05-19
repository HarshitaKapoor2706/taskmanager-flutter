
import 'package:flutter/material.dart';
import 'package:taskmanager/model/task.dart';

class TasksItem extends StatelessWidget{

const TasksItem(this.task , {super.key});

final Task task;
@override
  Widget build(BuildContext context) {
    return  Card(child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),
      
        
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title, 
              
        
            
            
            style : Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
           
      
            ),
            const SizedBox(height: 4,),

            Text(
              task.description, 
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,),
            const SizedBox(height: 4,),
            Row(
             
              children: [
                
             
                    Text(
                      task.formattedDate , 
                      style:Theme.of(context).textTheme.titleSmall),
                  ],
                )
              ],
            )
          ,
        )
      );
    
  }
}