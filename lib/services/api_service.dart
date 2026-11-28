import 'dart:convert';  //for json conversions has tojson and fromjson build in func
import 'package:http/http.dart' as http;
import'../models/book.dart';

class ApiService {
  static const String baseUrl = "http://192.168.1.151:8001";


  Future <List<Book>> getBooks() async {
    // future because we will not get list immediately it will have to wait for responses , async because it cant pause other processes while waiting
    final response = await http.get(Uri.parse("$baseUrl/books/get"),
      //uri.parse converts text into url obj that http.get understands
    );
    if (response.statusCode == 200) {
      List <dynamic> jsonData = jsonDecode(response.body);
      //response.body is JUST a json string , decode converts it into a list of dicts
      return jsonData.map((book) => Book.fromJson(book)).toList();
      // map iterates thru everything , the inner code maps everything in book to class book and in end converts to list
    } else {
      throw Exception("unable to load books");
    }
  }

  Future <void> addBooks(Book book)async{
    final response = await http.post(Uri.parse("${baseUrl}/books/create"),
        headers : {
          "Content-type" : "application/json",
        },
        body : jsonEncode(book.toJson()),
    );

    if(response.statusCode!=201){
      throw Exception("unable to create book");
    }
  }


Future <void>  deleteBook (String id) async {
    final response = await http.delete(Uri.parse("${baseUrl}/delete/${id}"));
  if (response.statusCode != 200){
    throw Exception (" not able to delete book");
  }
}



}