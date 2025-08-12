class Employee {
  String name;
  String position;
  String secretary;
  String phone;
  String fax;
  String email;
  String imagePath;

  Employee({
    required this.name,
    required this.position,
    required this.secretary,
    required this.phone,
    required this.fax,
    required this.email,
    required this.imagePath,
  });

  factory Employee.fromJson(String key, Map<String, dynamic> json) {
    return Employee(
      name: json['name'],
      position: json['position'],
      secretary: json['secretary'],
      phone: json['phone'],
      fax: json['fax'],
      email: json['email'],
      imagePath: "assets/images/$key.jpg", // auto-link image with ID
    );
  }
}
