import 'dart:convert';

import 'package:http/http.dart' as http;

class OfflineAIService {
  Future<String> askOffAI(String question) async {
    try {
      final response = await http.post(
        Uri.parse("http://192.168.100.53:11434/api/generate"),

        headers: {"Content-Type": "application/json"},

        body: jsonEncode({
          "model": "tinyllama",

          "prompt": question,

          "stream": false,
        }),
      );

      final data = jsonDecode(response.body);

      return data['response'];
    } catch (e) {
      return "Error: $e";
    }
  }
}
