import 'package:flutter/material.dart';

class NotificationWidget extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String avatarImage;

  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage = '',
  });

  Widget buildAvatar() {
    // Empty image: show default person icon
    if (avatarImage.isEmpty) {
      return const CircleAvatar(
        radius: 22,
        backgroundColor: Color(0xFFE4E6EB),
        child: Icon(Icons.person, color: Colors.black),
      );
    }

    // Online image
    if (avatarImage.startsWith('http')) {
      return CircleAvatar(
        radius: 22,
        backgroundColor: const Color(0xFFE4E6EB),
        child: ClipOval(
          child: Image.network(
            avatarImage,
            width: 44,
            height: 44,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.person, color: Colors.black);
            },
          ),
        ),
      );
    }

    // Local asset image
    return CircleAvatar(
      radius: 22,
      backgroundColor: const Color(0xFFE4E6EB),
      child: ClipOval(
        child: Image.asset(
          avatarImage,
          width: 44,
          height: 44,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.person, color: Colors.black);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}