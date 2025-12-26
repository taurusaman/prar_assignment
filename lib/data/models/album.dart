class Album {
  final int id;
  final int userId;
  final String title;

  Album({required this.id, required this.userId, required this.title});

  factory Album.fromJson(Map<String, dynamic> json) => Album(
        id: json['id'] as int,
        userId: json['userId'] is int ? json['userId'] as int : int.parse('${json['userId']}'),
        title: json['title'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'title': title,
      };
}
