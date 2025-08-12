import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/image_model.dart';

class ImageRepository {
  Future<List<ImageModel>> fetchImages() async {
    final response = await http.get(Uri.parse('https://picsum.photos/v2/list?page=1&limit=10'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => ImageModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load images');
    }
  }
}
