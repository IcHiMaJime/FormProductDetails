// lib/models/user_data.dart
class UserData {
  final String name;
  final String email;
  final String phone;
  final String gender;

  UserData({
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
  });

  factory UserData.fromController({
    required String name,
    required String email,
    required String phone,
    required String gender,
  }) {
    return UserData(
        name: name,
        email: email,
        phone: phone,
        gender: gender
    );
  }

  Map<String, String> toMap() {
    return {
      'Name': name,
      'Email' : email,
      'Phone' : phone,
      'Gender' : gender,
    };
  }

  // ITO ANG KONEKSIYON SA REUSABLE DIALOG:
  // Gumagawa ito ng single string output na ipapasa sa ResultDialog
  @override
  String toString() {
    return 'Name: $name\n'
        'Email: $email\n'
        'Phone: $phone\n'
        'Gender: $gender';
  }
}