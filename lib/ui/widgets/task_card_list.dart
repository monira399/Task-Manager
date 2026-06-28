import 'package:flutter/material.dart';

class TaskCardList extends StatelessWidget {
  const TaskCardList({
    super.key, required this.status,
  });

  final String status;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8)
      ),
      tileColor: Colors.white,
      title: Text('Title will be here'),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Text('Description'),
          Text('Date: 12/12/2022', style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.black
          ),),
          Row(
            children: [
              Chip(label: Text(status),
                backgroundColor: Colors.blue,
                labelStyle: TextStyle(
                    color: Colors.white
                ),
                padding: EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)
                ),
              ),
              Spacer(),
              IconButton(onPressed: (){}, icon: Icon(Icons.delete),
                color: Colors.grey,),
              IconButton(onPressed: (){}, icon: Icon(Icons.edit),
                color: Colors.grey,),
            ],
          )
        ],
      ),
    );
  }
}