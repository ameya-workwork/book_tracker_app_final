import 'package:flutter/material.dart';
import 'models/book.dart';
import 'services/api_service.dart';

void main() {
  runApp(const InsertBookPage());
}

class InsertBookPage extends StatefulWidget {
  const InsertBookPage({super.key});

  @override
  State<InsertBookPage> createState() => _InsertBookPageState();
}

class _InsertBookPageState extends State<InsertBookPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController quoteController = TextEditingController();
  final TextEditingController writerController = TextEditingController();
  final TextEditingController ratingController = TextEditingController();
  final ApiService apiService = ApiService();

  @override
  void dispose() {
    titleController.dispose();
    quoteController.dispose();
    writerController.dispose();
    ratingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      appBar: AppBar(
        title: const Text("Insert Book"),
        backgroundColor: const Color(0xFFD86D92),
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: "B O O K  T I T L E",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "please enter a valid title";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: quoteController,
                decoration: const InputDecoration(
                  labelText: "F A V  Q U O T E",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "please enter a valid quote";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: writerController,
                decoration: const InputDecoration(
                  labelText: "A U T H O R",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "please enter a valid author";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: ratingController,
                decoration: const InputDecoration(
                  labelText: "R A T E ",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "please enter a valid rating";
                  }
                  if (int.tryParse(value) == null) {
                    return "please enter a number";
                  }
                  return null;
                },
              ),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    Book book = Book(
                      id: "",
                      title: titleController.text,
                      quote: quoteController.text,
                      writer: writerController.text,
                      rating: int.parse(ratingController.text),
                    );
                    await apiService.addBooks(book);
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("book added successfully"),
                        ),
                      );
                      Navigator.pop(context);
                    }
                  }
                },
                child: const Text("saved!"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
