import 'dart:convert';

import 'package:crop_d_ai2/constants/api_keys.dart';
import 'package:http/http.dart' as http;

class YouTubeService {
  final apiKey = ApiKeys.youTubeApiKey;

  Future<List<dynamic>> fetchVideos() async {
    final url = Uri.parse(
      "https://www.googleapis.com/youtube/v3/search"
      "?part=snippet"
      "&maxResults=10"
      "&q=agriculture farming crops"
      "&type=video"
      "&key=$apiKey",
    );

    final response = await http.get(url);

    final data = jsonDecode(response.body);

    return data['items'];
  }
}
