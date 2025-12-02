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
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  List<Notes> currNotes = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  /// --------------------------- POST REQUEST ---------------------------
  Future<void> sendData() async {
    final url = Uri.parse(api);

    final body = {
      "title": _titleController.text,
      "description": _descController.text,
      "status_of_completion": false,
    };

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      print("POST → ${response.statusCode}");
      print("Response → ${response.body}");

      // Reload data after adding
      fetchData();
    } catch (e) {
      print("POST ERROR: $e");
    }
  }

  /// --------------------------- GET REQUEST ---------------------------
  Future<void> fetchData() async {
    try {
      final response = await http.get(Uri.parse(api));

      print("GET → ${response.statusCode}");

      final data = jsonDecode(response.body);

      List<Notes> loaded = [];

      for (var item in data) {
        loaded.add(
          Notes(
            title: item['title'],
            desc: item['description'],
            status: item['status_of_completion'],
          ),
        );
      }

      setState(() {
        currNotes = loaded; // Replace old with fresh data
      });
    } catch (e) {
      print("GET ERROR: $e");
    }
  }

  /// --------------------------- DIALOG UI ---------------------------
  void _showMyDialog() {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.teal[200],
          title: const Text('Add New Note :)'),
          content: Column(
            mainAxisSize: MainAxisSize.min, // prevents overflow
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: "Title",
                  hintText: "Enter title...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _descController,
                decoration: InputDecoration(
                  labelText: "Description",
                  hintText: "Enter description...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Close'),
              onPressed: () => Navigator.pop(dialogContext),
            ),
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                sendData();

                _titleController.clear();
                _descController.clear();

                Navigator.pop(dialogContext);
              },
            ),
          ],
        );
      },
    );
  }

  /// --------------------------- UI PART ---------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal[800],
        onPressed: _showMyDialog,
        child: const Icon(Icons.add, color: Colors.white),
      ),

      backgroundColor: Colors.teal[300],

      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text("Home Page", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: currNotes.isEmpty
            ? const Center(child: Text("No Notes Found"))
            : ListView.builder(
                itemCount: currNotes.length,
                itemBuilder: (context, index) {
                  return ListContainer(note: currNotes[index]);
                },
              ),
      ),
    );
  }
}
