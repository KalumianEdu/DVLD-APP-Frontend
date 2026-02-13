import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:userapp/models/client.dart';

// shared
import '../shared/common.dart';

class ClientAPI {
  // Base URL
  final String baseUrl = Common.getBaseUrl();

  FutureOr<Map<String, dynamic>?> loginClient(
    String email,
    String password,
  ) async {
    final String url = baseUrl + "/api/auth/login";
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        'Accept': 'application/json',
      },
      body: jsonEncode({"email": email, "password": password}),
    );

    if (response.statusCode == 200) {
      print("Login Successfuly");
      return jsonDecode(response.body);
    } else {
      print("Failed to login client ${response.statusCode}");
    }
  }

  Future<int> registerClient(Client clientData) async {
    print("ensure that client password is : ${clientData.pass}");
    final String url = baseUrl + "/api/Users/add/client";

    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        'Accept': 'application/json',
      },
      body: jsonEncode({
        "personID": clientData.personID,
        "password": clientData.pass,
        "dateCreated": clientData.ceatedAt.toIso8601String(),
      }),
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

  Future<Map<String, dynamic>> getClient(int id) async {
    // later you should send Token
    final String url = baseUrl + "/api/Users/$id";

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        'Accept': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      print("fetched successfully ");
      return jsonDecode(response.body);
    } else {
      print("===========================================");
      print(response.statusCode);
      return {};
    }
  }

  // submit the application by clientID and typeID
  Future<bool> insertWatingApplication(int clientID, int typeID) async {
    final String url =
        baseUrl + "/api/data/create/application/$clientID/$typeID";

    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        'Accept': 'application/json',
      },
      body: jsonEncode({"clientID": clientID, "typeID": typeID}),
    );

    if (response.statusCode == 200) {
      print("Application submitted successfully.");
      return true;
    } else if (response.statusCode == 406) {
      print("Failed to submit application ${response.statusCode}");
      return false;
    } else {
      print("Failed to submit application ${response.statusCode}");
      return false;
    }
  }

  Future<bool> isThereAppointment(
    int testTypeID,
    int localDrivingLicenseApplicationID,
  ) async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/api/data/checking/isthereappointment/$testTypeID/$localDrivingLicenseApplicationID",
      ),
    );

    if (response.statusCode == 200) {
      // if the body return false that means 'there is no appointment'
      return response.body == "false" ? false : true;
    }

    return true;
  }

  Future<bool> isTestPassed(
    int localDrivingLicenseApplicationID,
    int testTypeID,
  ) async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/api/data/checking/istestpassed/$localDrivingLicenseApplicationID/$testTypeID",
      ),
    );
    if (response.statusCode == 200) {
      return response.body == "false" ? false : true;
    }

    return true;
  }

  // create an appoitment
  Future<bool> createTestAppointment(
    int testTypeID,
    int localDrivingLicenseApplicationID,
    DateTime appointmentDate,
  ) async {
    final response = await http.post(
      Uri.parse(
        "$baseUrl/api/data/create/test/appointment/$testTypeID/$localDrivingLicenseApplicationID/$appointmentDate",
      ),
    );

    if (response.statusCode == 201) {
      return true;
    } else {
      return false;
    }
  }
}
