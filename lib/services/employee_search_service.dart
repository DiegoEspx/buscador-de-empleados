import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:buscador_empleados/models/employee.dart';

class EmployeeSearchService {
  final StreamController<String> _queryController = StreamController<String>();
  final StreamController<List<Employee>> _resultsController =
      StreamController<List<Employee>>.broadcast();

  Stream<List<Employee>> get resultsStream => _resultsController.stream;
  Sink<String> get querySink => _queryController.sink;

  List<Employee> _all = [];
  Timer? _debounce;

  EmployeeSearchService() {
    _init(); 
    _queryController.stream.listen(_onQuery);
  }

  Future<void> _init() async {
    try {
      _all = await _fetchEmployeesFromDummyJson();
      _resultsController.add(_all);
    } catch (e) {
      _resultsController.addError('Error cargando empleados: $e');
    }
  }

  Future<List<Employee>> _fetchEmployeesFromDummyJson() async {
    final uri = Uri.parse('https://dummyjson.com/users?limit=100');
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('HTTP ${res.statusCode}');
    }
    final Map<String, dynamic> data = json.decode(res.body);
    final List<dynamic> users = data['users'] ?? [];
    return users.map((u) {
      final first = u['firstName'] ?? '';
      final last  = u['lastName']  ?? '';
      final name  = '$first $last'.trim();
      final role  = (u['company']?['department'] ?? u['email'] ?? '').toString();
      return Employee(
        id: u['id'].toString(),
        name: name,
        role: role,
      );
    }).toList();
  }

  void _onQuery(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      final q = query.trim().toLowerCase();
      if (q.isEmpty) {
        _resultsController.add(_all);
        return;
      }
      final filtered = _all.where((e) {
        return e.name.toLowerCase().contains(q) ||
                e.role.toLowerCase().contains(q);
      }).toList();
      _resultsController.add(filtered);
    });
  }

  void dispose() {
    _debounce?.cancel();
    _queryController.close();
    _resultsController.close();
  }
}
