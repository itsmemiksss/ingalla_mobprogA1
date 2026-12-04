
import 'package:flutter/material.dart';
import 'package:ingalla_mobprog/screens/detail_screen.dart';

class NotificationWidget extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String avatarImage;

  // Details passed to DetailScreen
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;

  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage = '',
    this.postContent = '',
    this.date = '',
    this.numOfLikes = 0,
    this.imageUrl = '',
  });

  Widget buildAvatar() {
    if (avatarImage.isEmpty) {
      return const CircleAvatar(
        radius: 22,
        backgroundColor: Color(0xFFE4E6EB),
        child: Icon(Icons.person, color: Colors.black),
      );
    }

    final image = avatarImage.startsWith('http')
        ? Image.network(
            avatarImage,
            width: 44,
            height: 44,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person, color: Colors.black),
          )
        : Image.asset(
            avatarImage,
            width: 44,
            height: 44,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person, color: Colors.black),
          );

    return CircleAvatar(
      radius: 22,
      backgroundColor: const Color(0xFFE4E6EB),
      child: ClipOval(child: image),
    );
  }

  void openDetailScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: name,
          postContent: postContent,
          date: date,
          numOfLikes: numOfLikes,
          imageUrl: imageUrl,
          profileImageUrl: avatarImage,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => openDetailScreen(context),
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildAvatar(),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'Posted: $post',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 11,
                      fontStyle: FontStyle.italic,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz, color: Colors.black),
          ],
        ),
      ),
    );
  }
}
