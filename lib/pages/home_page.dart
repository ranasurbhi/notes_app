import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:notes_app/constants/api.dart';
import 'package:notes_app/models/notes.dart';
import 'package:notes_app/widgets/list_container.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Notes> currNotes = [
    Notes(
      title: "Learn Flutter",
      desc: "Complete widgets and build first UI",
      status: false,
    ),
    Notes(
      title: "Make Django API",
      desc: "Create model, serializer and test endpoints",
      status: true,
    ),
    Notes(
      title: "Gym Goal",
      desc: "Run 2 KM + stretching 10 minutes",
      status: false,
    ),
    Notes(
      title: "DSA Practice",
      desc: "Solve 2 DP and 1 Tree question",
      status: true,
    ),
  ];

  @override
  void initState(){
    super.initState();
    fetchData(); 
  }

  void fetchData() async{
    
    try{
      final response=await http.get(Uri.parse(api));
      var data=response.body;
      // currNotes=jsonDecode(data);
      for(var item in jsonDecode(data)){
        Notes n=Notes(title: item['title'],desc: item['description'],status: item['status_of_completion']);
        currNotes.add(n);
      }
      // print(jsonDecode(data));
     
    }
    catch(e){
      print("the prblm is");
      print(e);

    }
    
    setState(() {
      
    });
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor:  Colors.teal[300],
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text("Home Page",style: TextStyle(color:Colors.white),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: currNotes.length,
          itemBuilder: (context, index) {
            final note=currNotes[index];
            return ListContainer(note: note);
          },
        ),
      ),
    );
  }
}

