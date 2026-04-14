class User {
  final int id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});
  // Constructor với named parameters và 
  //required để đảm bảo tất cả trường được cung cấp khi tạo instance

  // Chuyển JSON → User object
  factory User.fromJson(Map<String, dynamic> json) {// Factory constructor để tạo User từ JSON
    return User(id: json['id'], name: json['name'], email: json['email']);// Trả về instance User với dữ liệu từ JSON
  }
}
