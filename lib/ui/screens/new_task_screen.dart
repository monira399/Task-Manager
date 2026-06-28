
import 'package:flutter/material.dart';
import 'package:my_task_manager/ui/screens/add_new_task_screen.dart';

import '../widgets/task_card.dart';
import '../widgets/task_card_list.dart';
class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 16,),
          SizedBox(
            height: 100,
            child: ListView.separated(
              itemCount: 4,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return TaskCard(title: 'New', count: 2,);
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: 8,);
              },
            ),
          ),
          Expanded(child: ListView.separated(
            itemCount: 10,
              itemBuilder: (context, index) {
                return TaskCardList(status: 'New',);
              },
              separatorBuilder: (context, index){
                return SizedBox(height: 8,);
              },))
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: _onTapAddNewButton,child: Icon(Icons.add),),
    );
  }

  void _onTapAddNewButton(){
    Navigator.push(context, MaterialPageRoute(builder: (context) => AddNewTaskScreen()));
  }
}




