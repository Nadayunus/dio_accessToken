class Auth{
  final int id;
  final String username;
  final String accessToken;
  Auth({required this.id,required this.username,required this.accessToken});

  factory Auth.fromJson(Map<String,dynamic> json){
    return Auth(
      id: json['id'] ?? 0, 
      username: json['username'] ?? '', 
      accessToken: json['token'] ?? json['accessToken']);
  }
}