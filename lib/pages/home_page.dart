import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:notes/Services/auth.dart';
import 'package:notes/pages/notes_page.dart';
import 'note_view.dart';
import 'package:notes/Services/database.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key});

  final User? user = FirebaseAuth.instance.currentUser;

  Future<void> signOut() async {
    await AuthService().signOut();
  }

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final AuthService _auth = AuthService();
  User? _user;

  @override
  void initState() {
    super.initState();
    _getCurrentUser();
  }

  Future<void> _getCurrentUser() async {
    User? user = FirebaseAuth.instance.currentUser;
    setState(() {
      _user = user;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _auth.signOut();
              setState(() {
                _user = null;
              });
            },
          ),
        ],
      ),
      body: StreamBuilder(
        stream: fetchUserNotes(FirebaseAuth.instance.currentUser!.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.value == null) {
            return const Center(child: Text('No notes yet'));
          }

          final Map<dynamic, dynamic> notesMap =
              snapshot.data!.value as Map<dynamic, dynamic>;

          final notes = notesMap.entries.toList();

          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (BuildContext context, index) {
              final note = notes[index];
              return Container(
                
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.0),
                  color: const Color.fromARGB(255, 68, 68, 68),
                ),
                child: ListTile(
                  title: Text(
                    note.value['title'] ?? 'No Title',
                    style: TextStyle(fontWeight: FontWeight.bold,),
                    maxLines: 1
                  ),
                  subtitle: Text(note.value['content'] ?? 'No Content', maxLines: 1),
                  trailing: Text(  
                    DateTime.fromMillisecondsSinceEpoch(
                      note.value['timestamp'] ?? 0,
                    ).toLocal().toString().split(' ')[0],
                    style: TextStyle(fontSize: 12),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NoteView(
                          noteId: note.key,
                          userId: FirebaseAuth.instance.currentUser!.uid,
                        ),
                      ),
                    );
                  },
                  onLongPress: (){
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Delete Note'),
                      content: const Text('Are you sure you want to delete this note?'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () async {
                            await deleteNoteFromDatabase(
                              FirebaseAuth.instance.currentUser!.uid,
                              note.key,
                            );
                            Navigator.of(context).pop();
                          },
                          child: const Text('Delete', style: TextStyle(color: Colors.red),),
                        ),
                      ],
                    ),
            );},
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NotesPage()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
