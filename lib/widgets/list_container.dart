import 'package:flutter/material.dart';
import 'package:notes_app/models/notes.dart';

class ListContainer extends StatelessWidget {
  const ListContainer({
    super.key,
    required this.note,
  });

  final Notes note;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.teal,
    
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(note.title,
          style: TextStyle(
            color:Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),),
          // SizedBox(height: 5,),
          Text(note.desc,style:TextStyle(color: Colors.white)),
          // Text(note.status),
        ],   
      ),
    );
  }
}
