import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class NoteView extends StatefulWidget {
  NoteView({super.key, required this.userId, required this.noteId});

  final String userId;
  final String noteId;

  @override
  State<NoteView> createState() => _NoteViewState();
}

class _NoteViewState extends State<NoteView> {
  late final DatabaseReference noteRef;
  TextEditingController noteContentController = TextEditingController();
  TextEditingController noteTitleController = TextEditingController();
  @override
  void initState() {
    super.initState();

    final database = FirebaseDatabase.instanceFor(
      app: FirebaseDatabase.instance.app,
      databaseURL:
          'https://notes-5461c-default-rtdb.asia-southeast1.firebasedatabase.app',
    );
    noteRef = database.ref('notes/${widget.userId}/${widget.noteId}');

    noteRef.get().then((snapshot) {
      if (!snapshot.exists) return;

      final data = snapshot.value as Map<dynamic, dynamic>;

      noteTitleController.text = data['title'] ?? '';
      noteContentController.text = data['content'] ?? '';
    });
  }

  Future<void> updateNote(
    String userId,
    String noteId,
    String title,
    String content,
  ) async {
    final db = FirebaseDatabase.instanceFor(
      app: FirebaseDatabase.instance.app,
      databaseURL:
          'https://notes-5461c-default-rtdb.asia-southeast1.firebasedatabase.app',
    );

    await db.ref('notes/$userId/$noteId').update({
      'title': title,
      'content': content,
      'updatedAt': ServerValue.timestamp,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: noteTitleController,
          decoration: InputDecoration(
            hintText: 'Title',
            border: InputBorder.none,
          ),
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () async {
              await updateNote(
                widget.userId,
                widget.noteId,
                noteTitleController.text,
                noteContentController.text,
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
