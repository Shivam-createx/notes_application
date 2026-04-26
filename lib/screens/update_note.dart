import 'package:flutter/material.dart';
import 'package:notes_application/providers/db_provider.dart';
import 'package:notes_application/utils/note_model.dart';
import 'package:provider/provider.dart';

class UpdateNote extends StatefulWidget {
  final NoteModel note;
  const UpdateNote({super.key, required this.note});

  @override
  State<UpdateNote> createState() => _UpdateNoteState();
}

class _UpdateNoteState extends State<UpdateNote> {
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  @override
  void initState() {
    title.text = widget.note.title;
    desc.text = widget.note.desc;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Note')),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 500),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                TextFormField(
                  controller: title,
                  decoration: InputDecoration(hintText: 'Title'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter a Title';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: desc,
                  decoration: InputDecoration(hintText: 'Description'),
                  maxLines: 5,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Describe a Little bit...';
                    }
                    return null;
                  },
                ),
                Consumer<DbProvider>(
                  builder: (context, provider, child) {
                    return provider.isloading
                        ? Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                provider.updateNote(
                                  title.text,
                                  desc.text,
                                  widget.note.id,
                                );
                              }
                            },
                            child: Text('Update'),
                          );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
