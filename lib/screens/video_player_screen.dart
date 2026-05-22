import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class VideoPlayerScreen
    extends StatefulWidget {

  final String videoId;

  const VideoPlayerScreen({
    super.key,
    required this.videoId,
  });

  @override
  State<VideoPlayerScreen> createState() =>
      _VideoPlayerScreenState();
}

class _VideoPlayerScreenState
    extends State<VideoPlayerScreen> {

  late YoutubePlayerController
  controller;

  @override
  void initState() {

    super.initState();

    controller =
        YoutubePlayerController.fromVideoId(

          videoId: widget.videoId,

          autoPlay: false,

          params:
          const YoutubePlayerParams(

            showFullscreenButton: true,

            strictRelatedVideos: true,

            enableJavaScript: true,

            playsInline: true,

            showControls: true,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      appBar: AppBar(

        backgroundColor: Colors.black,

        elevation: 0,
      ),

      body: Center(

        child: AspectRatio(

          aspectRatio: 16 / 9,

          child: YoutubePlayer(
            controller: controller,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {

    controller.close();

    super.dispose();
  }
}