import 'dart:convert';
import 'package:hive_flutter/adapters.dart';
import 'package:http/http.dart' as http;

// Common
import '../shared/common.dart';

class DataApi {
  final String baseUrl = Common.getBaseUrl();
  var box = Hive.box('cacheBox');

  Future<List<dynamic>> getDrivingServices() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/data/get/driving/services'),
    );

    if (response.statusCode != 200) {
      return [];
    }
    print("Successfully fetched data");
    return jsonDecode(response.body);
  }

  // here you should return list of license if avaible by {id}
  Future<List<dynamic>> getListDrivingLicenses(int clientID) async {
    // if cached data exist -> return cached data
    if (box.containsKey('drivinglicenses')) {
      print("Data fetched from cache");
      return box.get('drivinglicenses');
    }

    // Otherwise, fethc data from API and cache it
    final response = await http.get(
      Uri.parse("$baseUrl/api/data/get/driving/license/$clientID"),
    );

    if (response.statusCode != 200) {
      return [];
    }
    // Save to cache
    box.put('drivinglicenses', jsonDecode(response.body));

    return jsonDecode(response.body);
  }

  // return list of application by clientID
  Future<List<dynamic>> getAllApplication(int clientID) async {
    final response = await http.get(
      Uri.parse("$baseUrl/api/data/get/applications/$clientID"),
    );

    if (response.statusCode != 200) {
      print("Status Code: ${response.statusCode}, in getAllApplication");

      return [];
    }
    print("Application has fetched successfully.");
    return jsonDecode(response.body);
  }

  // check is license is valid or not
  Future<bool> isLicenseExist(int clientID, int typeID) async {
    final response = await http.get(
      Uri.parse("$baseUrl/api/data/islicenseexist/$clientID/$typeID"),
    );

    if (response.statusCode != 200) {
      print("Status Code: ${response.statusCode}, in isLicenseExist");
      return false;
    } else {
      print("isLicenseExist fetched successfully.");
      var result = jsonDecode(response.body);

      if (result == 1)
        return true;
      else
        return false;
    }
  }

  // Get all Wating Applications by ClientID
  Future<List<dynamic>> getWatingApplications(int clientID) async {
    final response = await http.get(
      Uri.parse("$baseUrl/api/data/get/watingapplication/$clientID"),
    );

    if (response.statusCode != 200) {
      print("Status Code: ${response.statusCode}, in getWatingApplications");

      return [];
    }
    print("Wating Applications has fetched successfully.");
    return jsonDecode(response.body);
  }

  // Get All Local Driving License Applications
  Future<List<dynamic>> getLocalDrivingLicenseApp(int clientID) async {
    final response = await http.get(
      Uri.parse("$baseUrl/api/data/get/local/driving/application/$clientID"),
    );

    if (response.statusCode != 200) {
      print(
        "Status Code: ${response.statusCode}, in getLocalDrivingLicenseApp",
      );

      return [];
    }

    print("Local Driving License Applications has fetched successfully.");
    return jsonDecode(response.body);
  }

  // Get All Test Appoitnments By ClientID
  Future<List<dynamic>> getAllTestAppointment(int clientID) async {
    // if cached data exist -> return cached data
    if (box.containsKey('testappointments')) {
      return box.get('testappointments');
    }

    // otherwise, fetch data from API and cache it
    final response = await http.get(
      Uri.parse("$baseUrl/api/data/get/all/test/appointment/$clientID"),
    );

    if (response.statusCode == 200) {
      box.put('testappointments', jsonDecode(response.body));
      return box.get('testappointments');
    } else {
      box.put('testappointments', jsonDecode(response.body));
      return box.get('testappointments');
    }
  }

  Future<bool> IsNationalNumberExist(String nationalNumber) async {
    final response = await http.get(
      Uri.parse("$baseUrl/api/data/isnationalnumberexist/$nationalNumber"),
    );

    if (response.statusCode == 200) {
      return response.body == "true" ? true : false;
    }

    return false;
  }

  Future<bool> IsEmailExist(String email) async {
    final response = await http.get(
      Uri.parse("$baseUrl/api/data/isEmailexist/$email"),
    );

    if (response.statusCode == 200) {
      return response.body == "true" ? true : false;
    }

    return false;
  }

  Future<bool> IsPhoneNumberExist(String phoneNumber) async {
    final response = await http.get(
      Uri.parse("$baseUrl/api/data/isphonenumberexist/$phoneNumber"),
    );

    if (response.statusCode == 200) {
      return response.body == "true" ? true : false;
    }

    return false;
  }
}
