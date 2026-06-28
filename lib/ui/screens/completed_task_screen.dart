import 'package:flutter/material.dart';
import 'package:my_task_manager/ui/screens/add_new_task_screen.dart';

import '../widgets/task_card_list.dart';

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key});

  @override
  State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
}

class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 16,),
          Expanded(child: ListView.separated(
            itemCount: 2,
            itemBuilder: (context, index) {
              return TaskCardList(status: 'Completed',);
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



