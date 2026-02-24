import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:share_plus/share_plus.dart';

class PostCard extends StatelessWidget {
  final String username;
  final String content;
  final bool isVideo;
  final String mediaUrl;

  const PostCard({
    super.key,
    required this.username,
    required this.content,
    required this.isVideo,
    required this.mediaUrl,
  });

  void _sharePost() {
    Share.share('Check out this post from $username on Studio K!\n\n$content');
  }

  void _showCommentSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.5,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              const Text("Comments", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
              const Expanded(child: Center(child: Text("No comments yet.", style: TextStyle(color: Colors.grey)))),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Add a comment...",
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      ),
                    ),
                  ),
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text("Post", style: TextStyle(fontWeight: FontWeight.bold))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=$username')),
            title: Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: isVideo
                ? VideoPlayerWidget(url: mediaUrl) // This will now be recognized
                : Image.network(mediaUrl, height: 350, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    LikeButton(), // REMOVED 'const' HERE
                    const SizedBox(width: 16),
                    GestureDetector(onTap: () => _showCommentSheet(context), child: const Icon(Icons.chat_bubble_outline, size: 24)),
                    const SizedBox(width: 16),
                    GestureDetector(onTap: _sharePost, child: const Icon(Icons.send_rounded, size: 24)),
                    const Spacer(),
                    const Icon(Icons.bookmark_border, size: 24),
                  ],
                ),
                const SizedBox(height: 12),
                Text(content, style: const TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Ensure these classes are OUTSIDE the PostCard class braces
class VideoPlayerWidget extends StatefulWidget {
  final String url;
  const VideoPlayerWidget({super.key, required this.url});
  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.url))
      ..initialize().then((_) => setState(() {}))
      ..setLooping(true)
      ..play();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized
        ? AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller))
        : const SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
  }
}

class LikeButton extends StatefulWidget {
  const LikeButton({super.key});
  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool isLiked = false;
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isLiked = !isLiked;
          _scale = 1.4;
        });
        Future.delayed(const Duration(milliseconds: 100), () => setState(() => _scale = 1.0));
      },
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100),
        child: Icon(
          isLiked ? Icons.favorite : Icons.favorite_border,
          color: isLiked ? Colors.redAccent : Colors.black87,
        ),
      ),
    );
  }
}