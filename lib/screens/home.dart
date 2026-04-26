import 'package:flutter/material.dart';
import 'package:notes_application/providers/db_provider.dart';
import 'package:notes_application/providers/my_auth_provider.dart';
import 'package:notes_application/utils/route_helper.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    Provider.of<DbProvider>(context, listen: false).getNote();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen'),
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Logout'),
                  content: Text('Are You Sure, You Want to Logout?'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Provider.of<MyAuthProvider>(
                          context,
                          listen: false,
                        ).logout();
                      },
                      child: Text('Yes'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('No'),
                    ),
                  ],
                ),
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Consumer<DbProvider>(
        builder: (context, provider, child) {
          return provider.isloading
              ? Center(child: CircularProgressIndicator())
              : provider.notes.isEmpty
              ? Center(child: Text('Add a Note'))
              : ListView(
                  children: [
                    for (var note in provider.notes)
                      ListTile(
                        title: Text(note.title),
                        subtitle: Text(note.desc),
                        leading: Icon(Icons.book),
                        trailing: IconButton(
                          onPressed: () {
                            provider.deleteNote(note.id);
                          },
                          icon: Icon(Icons.delete_forever_outlined),
                        ),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            RouteHelper.updateNote,
                            arguments: note,
                          );
                        },
                      ),
                  ],
                );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, RouteHelper.addNote);
        },
        tooltip: 'Add new Note',
        child: Icon(Icons.add),
      ),
    );
  }
}
