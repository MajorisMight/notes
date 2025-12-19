import 'package:firebase_database/firebase_database.dart';



final database = FirebaseDatabase.instanceFor(
    app: FirebaseDatabase.instance.app,
    databaseURL:
        'https://notes-5461c-default-rtdb.asia-southeast1.firebasedatabase.app',
  );

Future<void> saveNoteToDatabase(
  String userId,
  String noteContent,
  String noteTitle,
) async {
  

  DatabaseReference notesRef = database.ref('notes/$userId');

  await notesRef.push().set({
    'title': noteTitle,
    'content': noteContent,
    'timestamp': ServerValue.timestamp,
    
  });
}

Stream<DataSnapshot> fetchUserNotes(String userId) {
  
  
  DatabaseReference notesRef = database.ref('notes/$userId');
  return notesRef.onValue.map((event) => event.snapshot);
}

Future<void> deleteNoteFromDatabase(String userId, String noteId) async {
  DatabaseReference noteRef = database.ref(
    'notes/$userId/$noteId',
  );
  await noteRef.remove();
}


