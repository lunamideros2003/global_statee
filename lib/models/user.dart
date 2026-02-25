class User {
  final String username;
  final String name;
  User({required this.username, required this.name});
  Map<String, dynamic> toMap() => {'username': username, 'name': name};
  factory User.fromMap(Map<String, dynamic> map) =>
      User(username: map['username'], name: map['name']);
}
