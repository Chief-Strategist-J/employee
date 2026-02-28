import 'dart:convert';

class Employee {
  final int id;
  final String name;
  final String email;
  final String designation;
  final DateTime joinDate;
  final bool isActive;
  final bool isFlagged;

  const Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.designation,
    required this.joinDate,
    required this.isActive,
    required this.isFlagged,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      designation: json['designation'] as String,
      joinDate: DateTime.parse(json['join_date'] as String),
      isActive: json['is_active'] as bool,
      isFlagged: json['is_flagged'] as bool,
    );
  }

  static List<Employee> listFromResponse(String responseBody) {
    final decoded = json.decode(responseBody) as Map<String, dynamic>;
    final List<dynamic> dataList = decoded['data'] as List<dynamic>;

    return dataList
        .map((e) => Employee.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}