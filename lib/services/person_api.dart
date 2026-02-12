import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:userapp/models/person.dart';

// Common
import '../shared/common.dart';

class PersonAPI {
  // Base URL
  final String baseUrl = Common.getBaseUrl() + "/api/Users/add/person";

  Future<int> registerPerson(Person personData) async {
    final String url = baseUrl;

    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        'Accept': 'application/json',
      },
      body: jsonEncode(personData.toMap()),
    );

    if (response.statusCode == 200) {
      // Registration successful
      print("Person registered successfully");
      return int.parse(response.body.toString().trim());
    } else {
      // Registration failed
      print("Failed to register person ${response.statusCode}");
      return -1;
    }
  }
}
