import 'package:flutter/material.dart';
import 'package:shrutiranga/auth/authservice.dart';
import 'package:shrutiranga/db/notesdatabase.dart';
import 'package:shrutiranga/pages/signinpage.dart';

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final _noteController = TextEditingController();
  final notesdb = NotesDatabase();
  final authService = AuthService();
  void addNewNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add a review"),
        content: TextField(controller: _noteController),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _noteController.clear();
            },
            child: Text("Cancel"),
          ),
          IconButton(
            onPressed: () async {
              try {
                await notesdb.createNotes(_noteController.text);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Thanks for your review")),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Error: $e")));
                }
              }
            },
            icon: Text("Save"),
          ),
        ],
      ),
    );
  }

  void updateNotes(dynamic id, String review) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          "Rewrite review",
          style: TextStyle(
            color: Colors.indigo,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        content: TextField(controller: _noteController),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _noteController.clear();
            },
            child: Text("Cancel"),
          ),
          IconButton(
            onPressed: () async {
              try {
                await notesdb.updateNotes(id, _noteController.text);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("updated your review")),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Error: $e")));
                }
              }
            },
            icon: Text("Save"),
          ),
        ],
      ),
    );
  }

  void deleteNotes(dynamic id) async {
    try {
      await notesdb.deletNotes(id);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Review Deleted")));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = authService.getCurrentUserUid();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Reviews",
          style: TextStyle(
            fontSize: 18,
            fontStyle: FontStyle.normal,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SigninPage()),
              );
            },
            icon: Icon(Icons.logout),
          ),
        ], //actions

        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNewNote,
        child: Icon(Icons.add),
      ),
      body: StreamBuilder(
        stream: notesdb.table.stream(primaryKey: ['id']).eq('uid', uid!),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return CircularProgressIndicator();
          }
          final notes = snapshot.data!;
          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              final id = note['id'];
              final content = note['reviews'];

              return ListTile(
                title: Text(
                  content,
                  style: TextStyle(
                    color: Colors.indigo,
                    fontWeight: FontWeight.normal,
                    fontSize: 12,
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        deleteNotes(id);
                      },
                      icon: Icon(Icons.delete, color: Colors.indigo),
                    ),
                    IconButton(
                      onPressed: () {
                        updateNotes(id, content);
                      },
                      icon: Icon(Icons.edit, color: Colors.indigo),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}


//note_page.dart