import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/book.dart';

void main() {
  runApp(const Booklist());
}
class Booklist extends StatefulWidget {
  const Booklist({super.key});

  @override
  State <Booklist> createState() => _Bookliststate();
}
class _Bookliststate extends State <Booklist>{
  final ApiService apiService = ApiService();
  List <Book> books = [];
  @override
  void initState(){
    super.initState();
    loadBooks();
  }
  Future <void> loadBooks() async {
    books= await apiService.getBooks();
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: AppBar(
        title: const Text("YOUR BOOK LIST!"),
        backgroundColor: Color(0xFFD86D92),
      ),

      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.blueAccent,
              border: Border.all(
                color: Colors.black,
                width: 1,
              ),
            ),
            child: Row(
              children :
              [Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  title: Text (books[index].title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  leading: Icon(Icons.favorite),
                ),
                ListTile(
                  title: Text("Author: ${books[index].writer}"),
                  leading: Icon(Icons.book_online_outlined),
                ),
                const SizedBox(height: 5),
                ListTile(
                title: Text("Quote: \"${books[index].quote}\"",
                    style: const TextStyle(fontStyle: FontStyle.italic)),
                  leading: Icon(Icons.wordpress),
                ),
                const SizedBox(height: 5),
                ListTile(
                  title: Text("Rating: ${books[index].rating}/5"),
                  leading: Icon(Icons.star),
                ),
              ],
            ),
                IconButton(onPressed: () async {
                  await apiService.deleteBook(books[index].id) ;
                }, icon: Icon(Icons.delete)),
            ]
          ),
          );
        },
      ),
    );
  }
}
