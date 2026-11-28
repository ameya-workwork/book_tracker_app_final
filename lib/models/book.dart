class Book{
  final String id;
  final String title;
  final String quote;
  final String writer;
  final int rating;

  Book ({
    required this.id,
    required this.title,
    required this.quote,
    required this.writer,
    required this.rating,
    //this. means whatever value is passed in must be stroed in variable as in if someone makes a var Book book{} then the vals would get stored like this
});

  factory Book.fromJson(Map<String, dynamic> json){ // from json to dart , fast api to flutter
    return Book(
      id:json['id'],
      title: json['title'],
      quote: json['quote'],
      writer: json['writer'],
      rating : json['rating'],
    );
  }
  Map<String, dynamic> toJson(){ // from dart to json, flutter to fastapi
    return{
      //note: in dart we write data_type:var
      //'id':id,
      'title':title,
      'quote':quote,
      'writer':writer,
      'rating':rating,
    };
  }
}