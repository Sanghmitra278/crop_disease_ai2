import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/api_keys.dart';

class AIService {
  /// CHANGE THIS
  /// Replace with your system IP
  static const String baseUrl = "http://192.168.100.53:11434";

  // Future<String> askAI(String question) async {
  //   try {
  //     final response = await http.post(
  //       Uri.parse("https://api.mistral.ai/v1/chat/completions"),
  //       headers: {
  //         "Authorization": "Bearer ${ApiKeys.GroqApiKey}",
  //         "Content-Type": "application/json",
  //       },
  //
  //       body: jsonEncode({
  //         "model": "open-mixtral-7b",
  //         "messages": [
  //           {
  //             "role": "system",
  //             "content": """
  //         You are an agriculture AI assistant.
  //
  //         Rules:
  //         - Answer only agriculture questions.
  //         - Give practical farming solutions.
  //         - Keep answers concise.
  //         - Prefer organic recommendations.
  //         """,
  //           },
  //
  //           {"role": "user", "content": question},
  //         ],
  //         "temperature": 0.6,
  //         "max_tokens": 180,
  //       }),
  //     );
  //
  //     final data = jsonDecode(response.body);
  //
  //     print(data);
  //
  //     if (response.statusCode == 200) {
  //       return data["choices"][0]["message"]["content"];
  //     } else {
  //       return "API Error:\n${data.toString()}";
  //     }
  //   } catch (e) {
  //     return "Connection Error:\n$e";
  //   }
  // }

  Future<String> askAI(String question) async {
    try {
      final response = await http.post(
        Uri.parse("https://api.groq.com/openai/v1/chat/completions"),

        headers: {
          "Authorization": "Bearer ${ApiKeys.GroqApiKey}",
          "Content-Type": "application/json",
        },

        body: jsonEncode({
          "model": "llama-3.1-8b-instant",
          "messages": [
            {
              "role": "system",
              "content": """
          You are an agriculture AI assistant.
          
          Give short practical farming answers.
          """,
            },

            {"role": "user", "content": question},
          ],
          "temperature": 0.6,
          "max_tokens": 180,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return data["choices"][0]["message"]["content"];
      } else {
        return "API Error:\n${data.toString()}";
      }
    } catch (e) {
      return "Connection Error:\n$e";
    }
  }

  // Future<String> askAI(String question) async {
  //   try {
  //     final url = Uri.parse("$baseUrl/api/generate");
  //
  //     final response = await http.post(
  //       url,
  //
  //       headers: {"Content-Type": "application/json"},
  //
  //       body: jsonEncode({
  //         "model": "qwen2.5:7b",
  //         "prompt":
  //             """
  //       You are an AI agriculture expert.
  //
  //       Rules:
  //       - Answer only agriculture questions.
  //       - Give concise and practical responses.
  //       - Prefer organic suggestions.
  //       - Explain diseases clearly.
  //
  //       Question:
  //       $question
  //       """,
  //
  //         "stream": false,
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //
  //       return data["response"];
  //     } else {
  //       return "Server Error: ${response.statusCode}";
  //     }
  //   } catch (e) {
  //     return "Connection Error:\n$e";
  //   }
  // }
}
