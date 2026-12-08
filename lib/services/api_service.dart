import 'dart:convert';

import 'package:flutter_project/models/books_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  Future<BookModel> fetchBooks(String url) async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);
      return BookModel.fromJson(decodedData);
    } else {
      throw Exception("Failed to load books.");
    }
  }
}
