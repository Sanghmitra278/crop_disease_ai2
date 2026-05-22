import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../model/chat_msg.dart';
import '../services/ai_service.dart';
import '../services/offline_Service.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final SpeechToText speech = SpeechToText();

  final FlutterTts flutterTts = FlutterTts();

  bool isListening = false;
  final TextEditingController controller = TextEditingController();

  final ScrollController scrollController = ScrollController();

  final List<ChatMessage> messages = [];

  final AIService aiService = AIService();
  final OfflineAIService offAiService = OfflineAIService();

  bool isLoading = false;

  Future<void> sendMessage() async {

    final text =
    controller.text.trim();

    if (text.isEmpty) return;

    setState(() {

      messages.add(

        ChatMessage(
          text: text,
          isUser: true,
        ),
      );

      isLoading = true;
    });

    controller.clear();

    scrollToBottom();

    /// CHECK INTERNET
    final connectivityResult =
    await Connectivity()
        .checkConnectivity();

    final isOnline =
        connectivityResult !=
            ConnectivityResult.none;

    String aiResponse;

    /// ONLINE MODE
    if (isOnline) {

      aiResponse =
      await aiService.askAI(
        text,
      );

    } else {

      /// OFFLINE MODE
      aiResponse =
      await offAiService.askOffAI(
        text,
      );
    }

    setState(() {

      messages.add(

        ChatMessage(
          text: aiResponse,
          isUser: false,
        ),
      );

      isLoading = false;
    });

    scrollToBottom();
  }

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,

        duration: const Duration(milliseconds: 300),

        curve: Curves.easeOut,
      );
    });
  }

  @override
  void initState() {
    super.initState();

    initSpeech();
  }

  void initSpeech() async {
    await speech.initialize();

    await flutterTts.setLanguage("en-US");
    await flutterTts.setLanguage("hi-IN");
    await flutterTts.setSpeechRate(0.45);
  }

  void startListening() async {
    bool available = await speech.initialize();

    if (available) {
      setState(() {
        isListening = true;
      });

      speech.listen(
        onResult: (result) {
          setState(() {
            controller.text = result.recognizedWords;
          });
        },
      );
    }
  }

  void stopListening() async {
    await speech.stop();

    setState(() {
      isListening = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        titleSpacing: 10,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.15),

                shape: BoxShape.circle,
              ),

              child: const Icon(Icons.eco_rounded, color: Colors.green),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  "Farm AI",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),

                Text(
                  "Agriculture Assistant",
                  style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          /// CHAT AREA
          Expanded(
            child: messages.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.eco_rounded,
                          size: 80,
                          color: Colors.green.withOpacity(0.7),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "Ask anything about farming",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Crop diseases, irrigation,\nweather and fertilizers",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: messages.length + (isLoading ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == messages.length) {
                        return Row(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E293B),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                          ],
                        );
                      }
                      final message = messages[index];
                      return Row(
                        mainAxisAlignment: message.isUser
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (!message.isUser)
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.green.withOpacity(0.15),
                              child: const Icon(
                                Icons.smart_toy_rounded,
                                color: Colors.green,

                                size: 18,
                              ),
                            ),

                          if (!message.isUser) const SizedBox(width: 8),

                          Flexible(
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              padding: const EdgeInsets.all(16),
                              constraints: BoxConstraints(
                                maxWidth:
                                    MediaQuery.of(context).size.width * 0.75,
                              ),
                              decoration: BoxDecoration(
                                gradient: message.isUser
                                    ? const LinearGradient(
                                        colors: [
                                          Color(0xFF22C55E),
                                          Color(0xFF16A34A),
                                        ],
                                      )
                                    : const LinearGradient(
                                        colors: [
                                          Color(0xFF1E293B),
                                          Color(0xFF0F172A),
                                        ],
                                      ),

                                borderRadius: BorderRadius.only(
                                  topLeft: const Radius.circular(24),
                                  topRight: const Radius.circular(24),
                                  bottomLeft: Radius.circular(
                                    message.isUser ? 24 : 6,
                                  ),
                                  bottomRight: Radius.circular(
                                    message.isUser ? 6 : 24,
                                  ),
                                ),

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 12,
                                  ),
                                ],
                              ),

                              child: message.isUser
                                  ? Text(
                                      message.text,
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 15,
                                      ),
                                    )
                                  : MarkdownBody(
                                      data: message.text,
                                      styleSheet: MarkdownStyleSheet(
                                        p: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                          if (message.isUser) const SizedBox(width: 8),
                          if (message.isUser)
                            const CircleAvatar(
                              radius: 18,
                              backgroundColor: Color(0xFF22C55E),
                              child: Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                        ],
                      );
                    },
                  ),
          ),

          /// INPUT BAR
          SafeArea(
            top: false,
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 20,
                  ),
                ],
              ),

              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      style: GoogleFonts.poppins(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Ask about crops...",
                        hintStyle: GoogleFonts.poppins(color: Colors.grey),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      if (isListening) {
                        stopListening();
                      } else {
                        startListening();
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isListening
                              ? [Colors.red, Colors.redAccent]
                              : [
                                  const Color(0xC560DF8C),
                                  const Color(0xFF1A6A3A),
                                ],
                        ),
                        shape: BoxShape.circle,
                      ),

                      child: Icon(
                        isListening ? Icons.mic : Icons.mic_none_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 30),
                  GestureDetector(
                    onTap: sendMessage,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
