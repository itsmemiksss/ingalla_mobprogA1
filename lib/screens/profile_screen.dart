import 'package:flutter/material.dart';
import 'package:ingalla_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isFollowing = false;

  // PROFILE IMAGE
  Widget profileImage() {
    return CircleAvatar(
      radius: 50,
      backgroundColor: Colors.grey[300],
      child: ClipOval(
        child: Image.asset(
          'assets/images/brucewayne.jpg',
          width: 100,
          height: 100,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.person, size: 60);
          },
        ),
      ),
    );
  }

  // COVER PHOTO
  Widget coverPhoto() {
    return Image.asset(
      'assets/images/batman.jpg',
      width: double.infinity,
      height: 180,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          height: 180,
          color: Colors.black,
          child: const Center(
            child: Icon(
              Icons.bathtub_outlined,
              size: 60,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }

  // PROFILE HEADER
  Widget profileHeader() {
    return Column(
      children: [
        coverPhoto(),

        Transform.translate(
          offset: const Offset(0, -45),
          child: Column(
            children: [
              profileImage(),

              const SizedBox(height: 10),

              const Text(
                'Bruce Wayne',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const Text(
                'The Dark Knight',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Gotham City | Billionaire | Batman',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    '3K followers',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(width: 15),

                  const Text(
                    '500 following',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isFollowing = !isFollowing;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1877F2),
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      isFollowing ? 'Following' : 'Follow',
                    ),
                  ),

                  const SizedBox(width: 10),

                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Message'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // POSTS TAB
  Widget posts() {
    return ListView(
      padding: const EdgeInsets.all(8),
      children: const [
        PostCard(
          userName: 'Bruce Wayne',
          postContent:
              'I am vengeance. I am the night. I am Batman.',
          date: 'Today',
          numOfLikes: 1500,
          avatarImage: 'assets/images/brucewayne.jpg',
        ),

        PostCard(
          userName: 'Bruce Wayne',
          postContent:
              'Gotham needs a hero. I will always protect this city.',
          date: 'Yesterday',
          numOfLikes: 2300,
          avatarImage: 'assets/images/brucewayne.jpg',
        ),

        PostCard(
          userName: 'Bruce Wayne',
          postContent:
              'It is not who I am underneath, but what I do that defines me.',
          date: '2 days ago',
          numOfLikes: 3200,
          avatarImage: 'assets/images/brucewayne.jpg',
        ),
      ],
    );
  }

  // ABOUT TAB
  Widget about() {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        aboutItem(
          icon: Icons.work,
          title: 'Works',
          subtitle: 'CEO of Wayne Enterprises',
          description: 'Businessman and crime fighter.',
        ),

        const SizedBox(height: 20),

        aboutItem(
          icon: Icons.location_city,
          title: 'Lives in',
          subtitle: 'Gotham City',
          description: 'Protecting Gotham City.',
        ),

        const SizedBox(height: 20),

        aboutItem(
          icon: Icons.favorite,
          title: 'Interests',
          subtitle: 'Justice and protecting people',
          description: 'The Dark Knight of Gotham.',
        ),

        const SizedBox(height: 20),

        aboutItem(
          icon: Icons.person,
          title: 'Identity',
          subtitle: 'Batman',
          description: 'Secret identity: Bruce Wayne.',
        ),
      ],
    );
  }

  // ABOUT ITEM
  Widget aboutItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.grey[200],
          child: Icon(
            icon,
            color: Colors.black87,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                description,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // PHOTOS TAB
  Widget photos() {
    final images = [
      'assets/images/batman.jpg',
      'assets/images/brucewayne.jpg',
      'assets/images/legobatman.jpg',
      'assets/images/superman.jpg',
      'assets/images/superboy.jpg',
      'assets/images/spiderman.png',
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(5),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
      itemCount: images.length,
      itemBuilder: (context, index) {
        return Image.asset(
          images[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[300],
              child: const Icon(
                Icons.image,
                color: Colors.grey,
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          profileHeader(),

          const TabBar(
            labelColor: Color(0xFF1877F2),
            unselectedLabelColor: Colors.grey,
            indicatorColor: Color(0xFF1877F2),
            tabs: [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),

          Expanded(
            child: TabBarView(
              children: [
                posts(),
                about(),
                photos(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}