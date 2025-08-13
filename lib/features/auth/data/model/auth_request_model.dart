class AuthRequestModel {
  final String? id;
  final String? email;
  final String? password;
  final String? name;
  final String? phone;
  final String? image;
  final String? bio;

  AuthRequestModel({
    this.email,
    this.password,
    this.id,
    this.name,
    this.phone,
    this.image,
    this.bio,
  });

  Map<String, dynamic> toJson() {
    return {
      if (email != null) 'email': email,
      // 'password': password, // Usually excluded for security
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (id != null) 'id': id,
      if (image != null) 'image': image,
      "bio": bio ?? "Hello I'm new user",
    };
  }

  factory AuthRequestModel.fromJson(Map<String, dynamic> json) {
    return AuthRequestModel(
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      name: json['name'],
      phone: json['phone'],
      id: json['id'],
      image: json['image'],
      bio: json['bio'],
    );
  }

  AuthRequestModel copyWith({
    String? email,
    String? password,
    String? name,
    String? phone,
    String? id,
    String? image,
    String? bio,
  }) {
    return AuthRequestModel(
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      id: id ?? this.id,
      image: image ?? this.image,
      bio: bio ?? this.bio,
    );
  }
}
