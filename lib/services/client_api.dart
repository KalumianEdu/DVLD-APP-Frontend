import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:userapp/models/client.dart';

class ClientAPI {
  // Base URL
  final String baseUrl = "http://10.2.12.196:5159/api/Users/add/client";

  Future<int> registerClient(Client clientData) async {
    final String url = baseUrl;

    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        'Accept': 'application/json',
      },
      body: jsonEncode(clientData.toMap()),
    );

    if (response.statusCode == 200) {
      // Registration successful
      print("Client registered successfully");
      print("Response Body: ${response.body}");
      return int.parse(response.body.toString().trim());
    } else {
      // Registration failed
      print("Failed to register client ${response.statusCode}");
      return -1;
    }
  }
}
