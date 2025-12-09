import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<dynamic>> fetchPizzaData() async {
  final url = Uri.https(
    'pizza-and-desserts.p.rapidapi.com',
    '/pizzas',
  );

  final response = await http.get(
    url,
    headers: {
      'X-RapidAPI-Key': '3b388a98dbmsh4f7183f9766cc9fp13b5cajsndb98e80f40bb',
      'X-RapidAPI-Host': 'pizza-and-desserts.p.rapidapi.com',
    },
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    if (data is List) {
      return data;
    } else {
      throw Exception("Unexpected response format");
    }
  } else {
    throw Exception('Failed to load pizza data');
  }
}
