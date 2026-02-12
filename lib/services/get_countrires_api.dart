import 'dart:convert';
import 'package:http/http.dart' as http;

// Common
import '../shared/common.dart';

class CountriesApi {
  final String baseUrl = Common.getBaseUrl() + "/api/data/GetCountries";

  Future<List<dynamic>> GetCountries() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Faild to load Countries");
    }
  }
}
