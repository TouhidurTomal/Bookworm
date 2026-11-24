import 'dart:convert';
import 'package:http/http.dart' as http;

class BooksApiHelper {
  static const String _baseUrl = 'https://www.googleapis.com/books/v1/volumes';
  static const String _apiKey = 'AIzaSyBaXXBHri5Eab2mSgat3gH_Ej2B2KbuSuk';

  Future<List<Map<String, dynamic>>> fetchBooks({int page = 0, int pageSize = 15, String? category, String? query}) async {
    final startIndex = page * pageSize;
    String q = '';
    if (query != null && query.isNotEmpty) {
      q = query;
    } else if (category != null && category.isNotEmpty) {
      q = 'subject:$category';
    } else {
      q = 'a';
    }
    final url = '$_baseUrl?q=$q&maxResults=$pageSize&startIndex=$startIndex&key=$_apiKey';
    final response = await http.get(Uri.parse(url));
    print('API Response: ' + response.body); // Log the API response
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List items = data['items'] ?? [];
      return items.cast<Map<String, dynamic>>();
    } else {
      throw Exception('Failed to load books: ${response.statusCode}');
    }
  }
} 