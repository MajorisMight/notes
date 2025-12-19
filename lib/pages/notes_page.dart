import 'package:flutter/material.dart';
import 'package:notes/Services/database.dart';
import 'package:firebase_auth/firebase_auth.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {

  void showError(String message) {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Colors.red,
    ),
  );
}

  TextEditingController noteContentController = TextEditingController();
  TextEditingController noteTitleController = TextEditingController();
  String userId =
      FirebaseAuth.instance.currentUser!.uid; // Replace with actual user ID

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: noteTitleController,
          decoration: InputDecoration(
            hintText: 'New Note',
            border: InputBorder.none,
          ),
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              // Save note action
              if (
                  noteContentController.text.isEmpty) {
                showError('Note content cannot be empty.');
                return;
              }
              saveNoteToDatabase(
                userId,
                noteContentController.text,
                noteTitleController.text.isNotEmpty
                    ? noteTitleController.text
                    : 'New Note',
              );
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Center(
        child: SizedBox(
          // width: 300,
          height: MediaQuery.of(context).size.height,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextField(
              controller: noteContentController,
              decoration: const InputDecoration(
                hintText: 'Write Away...',
                border: InputBorder.none,
              ),
              maxLines: null,
              keyboardType: TextInputType.multiline,
            ),
          ),
        ),
      ),
    );
  }
}
