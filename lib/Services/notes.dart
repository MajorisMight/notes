import 'package:flutter/material.dart';

class NotesService extends StatefulWidget {
  const NotesService({super.key});

  @override
  State<NotesService> createState() => _NotesServiceState();
}

class _NotesServiceState extends State<NotesService> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Write Away...',
        ),
      ),
    );
  }
}