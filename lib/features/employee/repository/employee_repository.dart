import 'package:employee/features/employee/model/employee_model.dart';
import 'package:http/http.dart' as http;

class EmployeeRepository {
  final String baseUrl;

  EmployeeRepository({required this.baseUrl});

  Future<List<Employee>> fetchEmployees() async {
    final uri = Uri.parse('$baseUrl/api/employees');

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return Employee.listFromResponse(response.body);
    } else {
      throw Exception(
        'Failed to fetch employees. Status code: ${response.statusCode}',
      );
    }
  }
}