import 'package:flutter/material.dart';
import 'add_notes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> notes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[200],
        title: Center(
          child: const Text(
            "Notes App",
            style: TextStyle(
              fontSize: 24,
              color: Colors.teal,
              letterSpacing: 1,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: notes.isEmpty
            ? const Center(
              child: Text(
                "Belum Ada Catatan",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.teal,
                  letterSpacing: 1,
                ),
                ),
              )
            : ListView.builder(
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        notes[index],
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.teal[700],
                          letterSpacing: 1,
                        ),),
                    ),
                  );
                },
              ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green[200],
        foregroundColor: Colors.teal[700],
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddNotePage(),
            ),
          );

          if (result != null) {
            setState(() {
              notes.add(result);
            });
          }
        },
      ),
    );
  }
}
