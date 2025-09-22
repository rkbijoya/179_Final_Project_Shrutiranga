import 'package:shrutiranga/auth/authservice.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotesDatabase {
  final table = Supabase.instance.client.from('notes');
  final authService = AuthService();
  //insert
  Future<void> createNotes(String content) async {
    final uid = authService.getCurrentUserUid();
    await table.insert({'reviews': content, 'uid': uid});
  }

  //update
  Future<void> updateNotes(dynamic noteID, String content) async {
    await table.update({'reviews': content}).eq('id', noteID);
  }

  //delete
  Future<void> deletNotes(dynamic noteID) async {
    await table.delete().eq('id', noteID);
  }
}
