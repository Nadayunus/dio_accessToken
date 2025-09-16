class UserProfile{
  final int id;
  final String firstName;
  final String email;
  UserProfile({required this.id,required this.firstName,required this.email});

  factory UserProfile.fromJSon(Map<String,dynamic> json){
    return UserProfile(
      id: json['id'] ?? 0, 
      firstName: json['firstName'] ?? '', 
      email: json['email'] ?? '');
  }

}