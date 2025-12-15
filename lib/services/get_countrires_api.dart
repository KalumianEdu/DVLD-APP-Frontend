import 'dart:convert';
import 'package:http/http.dart' as http;

class CountriesApi {
  final String baseUrl = "http://10.2.12.196:5159/api/data/GetCountries";

  Future<List<dynamic>> GetCountries() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Faild to load Countries");
    }
  }
}
