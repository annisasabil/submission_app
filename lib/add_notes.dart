import 'package:flutter/material.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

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
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.teal,
            ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Isi catatanmu disini:",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.teal,
                  letterSpacing: 1,
                  ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: _noteController,
                maxLines: 5,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Ujian Dicoding ...",
                  hintStyle: TextStyle(
                    fontSize: 20,
                    letterSpacing: 1,
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors. green[200],
                ),
                onPressed: () {
                  if (_noteController.text.isNotEmpty) {
                    Navigator.pop(context, _noteController.text);
                  }
                },
                child: const Text(
                  "Simpan Catatan",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.teal,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
