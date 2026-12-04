import 'package:flutter/material.dart';
import 'package:ingalla_mobprog/widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      ['Test', 'Post', 'Description'],
      ['Cyrus Robles', 'New Post', 'Shared a new post.'],
      ['Roben Juanatas', 'Photo', 'Uploaded a new photo.'],
      ['Lego Spider-Man', 'Status', 'Shared a status update.'],
      ['Lego Batman', 'Post', 'Shared a new post.'],
      ['Peter Parker', 'Photo', 'Uploaded a photo.'],
      ['Bruce Wayne', 'Status', 'Updated his status.'],
      ['Tony Stark', 'New Post', 'Shared something new.'],
      ['Steve Rogers', 'Post', 'Shared a new post.'],
      ['Natasha Romanoff', 'Photo', 'Uploaded a photo.'],
      ['Thor Odinson', 'Status', 'Shared a status update.'],
      ['Wanda Maximoff', 'New Post', 'Created a new post.'],
      ['Clint Barton', 'Photo', 'Shared a new photo.'],
      ['Sam Wilson', 'Post', 'Shared a new post.'],
      ['Bucky Barnes', 'Status', 'Updated his status.'],
      ['Doctor Strange', 'New Post', 'Shared a new post.'],
      ['Carol Danvers', 'Photo', 'Uploaded a new photo.'],
      ['Black Panther', 'Post', 'Wakanda forever!'],
      ['Scott Lang', 'Status', 'Shared a status update.'],
      ['Peter Quill', 'New Post', 'Shared a new post.'],
    ];

    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final item = notifications[index];

        return Column(
          children: [
            NotificationWidget(
              name: item[0],
              post: item[1],
              description: item[2],
            ),
            const Divider(height: 1, color: Color(0xFFE0E0E0)),
          ],
        );
      },
    );
  }
}
