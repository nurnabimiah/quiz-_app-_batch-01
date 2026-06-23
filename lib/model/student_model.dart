class StudentModel {
  String name;
  String email;
  String password;
  String phoneNumber;
  String uid;

  StudentModel({
    required this.name,
    required this.email,
    required this.password,
    required this.phoneNumber,
    required this.uid
  });

  Map<String, dynamic> toMap() {
    var map = <String, dynamic> {
      'uid' : uid,
      'name' : name,
      'email' : email,
      'phoneNumber' : phoneNumber,
      'password' : password,
    };
    return map;
  }
}
