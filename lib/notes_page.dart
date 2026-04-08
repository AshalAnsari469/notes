import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
   final textController = TextEditingController();

void newNote(){
  showDialog(context: context, builder: (context)=> AlertDialog(content: TextField(
    controller: textController,
  ),
  actions: [
    TextButton(
        onPressed: (){
         saveNote();
         Navigator.pop(context);
         },
        child:const Text('Save'),)
  ],)
  );
}
void saveNote() async{
  await Supabase.instance.client
      .from('notes')
      .insert({'body': textController.text});

}
void deleteNote(int id )async{
  await Supabase.instance.client
      .from('notes')
      .delete()
      .eq('id', id);

}
final _notesStream =
    Supabase.instance.client.from('notes').stream(primaryKey: ['id']);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
          onPressed: newNote,
      child:const Icon(Icons.add),

      ),
      body: StreamBuilder<List<Map<String,dynamic>>>(

          stream: _notesStream,
          builder:(context,snapshot){
              if(!snapshot.hasData){
                return const Center(child: CircularProgressIndicator());
              }
              final notes = snapshot.data!;
              return ListView.builder(
                padding:  const EdgeInsets.symmetric(horizontal: 18, vertical: 25),
                  itemCount: notes.length,
                  itemBuilder: (context,index)
              {
                final note = notes[index];
                final noteText = note['body'];
                final noteId = note['id'];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text(
                      noteText,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: IconButton( icon: const Icon(Icons.delete, color: Colors.red,),
                    onPressed: (){
                      deleteNote(noteId);
                  },),



                  ),
                );

                },

              );
          }
      ),
    );
  }
}
