
import 'package:flutter/material.dart';
import 'package:ingalla_mobprog/widgets/newsfeed_card.dart';
import 'package:ingalla_mobprog/screens/detail_screen.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> posts = [
      {
        'name': 'Lego Spider-Man',
        'content': 'Friendly neighborhood Spider-Man! 🕷️',
        'date': '2 hours ago',
        'likes': 150,
        'profile': 'assets/images/legospiderman.jpg',
        'image': '',
      },
      {
        'name': 'Lego Batman',
        'content': 'I am vengeance. I am the night.',
        'date': '5 hours ago',
        'likes': 300,
        'profile': 'assets/images/legobatman.jpg',
        'image': 'assets/images/brucewayne.jpg',
      },
      {
        'name': 'Cyrus Robles',
        'content': 'Enjoying another beautiful day!',
        'date': 'Yesterday',
        'likes': 180,
        'profile': 'assets/images/spiderman.png',
        'image': 'https://cdn4.iconfinder.com/data/icons/avatars-xmas-giveaway/128/batman_hero_avatar_comics-1024.png',
      },
      {
        'name': 'Roben Juanatas',
        'content': 'New adventures, new memories!',
        'date': 'Yesterday',
        'likes': 250,
        'profile': 'assets/images/batman.jpg',
        'image': 'assets/images/iceman.jpg',
      },
      {
        'name': 'Iceman',
        'content': 'Keeping things cool! ❄️',
        'date': '2 days ago',
        'likes': 180,
        'profile': 'assets/images/iceman.jpg',
        'image': '',
      },
      {
        'name': 'Lightning McQueen',
        'content': 'Speed. I am speed! 🏎️',
        'date': '2 days ago',
        'likes': 350,
        'profile': 'assets/images/mcqueen.jpg',
        'image': '',
      },

      // VICTOR VON DOOM POST
      {
        'name': 'Victor Von Doom',
        'content': '',
        'date': 'October 10, 2023',
        'likes': 2000,
        'profile': 'https://wallpapers-clan.com/wp-content/uploads/2024/08/doctor-doom-pfp-3.jpg',
        'image': 'https://images.thedirect.com/media/article_full/avengers-doom.jpg',
      },

      {
        'name': 'Red Ranger',
        'content': 'It is morphin time!',
        'date': '3 days ago',
        'likes': 280,
        'profile': 'assets/images/red ranger.jpg',
        'image': '',
      },
      {
        'name': 'Superboy',
        'content': 'Ready to save the day!',
        'date': '4 days ago',
        'likes': 210,
        'profile': 'assets/images/superboy.jpg',
        'image': '',
      },
      {
        'name': 'Superman',
        'content': 'Up, up, and away! 🦸',
        'date': '5 days ago',
        'likes': 600,
        'profile': 'assets/images/superman.jpg',
        'image': '',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 10),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

        final String name = post['name'];
        final String content = post['content'];
        final String date = post['date'];
        final int likes = post['likes'];
        final String profile = post['profile'];
        final String image = post['image'];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: content,
                  date: date,
                  numOfLikes: likes,
                  imageUrl: image,
                  profileImageUrl: profile,
                ),
              ),
            );
          },
          child: NewsfeedCard(
            userName: name,
            postContent: content,
            date: date,
            numOfLikes: likes,
            profileImage: profile,
            postImage: image.isEmpty ? null : image,
            showPlaceholder: false,
          ),
        );
      },
    );
  }
}
