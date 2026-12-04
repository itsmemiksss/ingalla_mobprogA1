
import 'package:flutter/material.dart';
import 'package:ingalla_mobprog/constants.dart';
import 'package:ingalla_mobprog/screens/detail_screen.dart';

class NewsfeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? profileImage;
  final String? postImage;
  final bool showPlaceholder;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.profileImage,
    this.postImage,
    this.showPlaceholder = false,
  });

  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  bool isLiked = false;

  final TextEditingController commentController =
      TextEditingController();

  final List<String> comments = [];

  bool showComments = false;

  void addComment() {
    if (commentController.text.trim().isEmpty) return;

    setState(() {
      comments.add(commentController.text.trim());
      commentController.clear();
      showComments = true;
    });
  }

  // OPEN DETAIL SCREEN
  void openDetailScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: widget.numOfLikes + (isLiked ? 1 : 0),
          imageUrl: widget.postImage ?? '',
          profileImageUrl: widget.profileImage ?? '',
        ),
      ),
    );
  }

  // PROFILE IMAGE
  Widget buildProfileImage() {
    if (widget.profileImage == null ||
        widget.profileImage!.isEmpty) {
      return CircleAvatar(
        radius: 22,
        backgroundColor: fbPrimary,
        child: Text(
          widget.userName.isNotEmpty
              ? widget.userName[0].toUpperCase()
              : '?',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    // NETWORK IMAGE
    if (widget.profileImage!.startsWith('http')) {
      return CircleAvatar(
        radius: 22,
        backgroundColor: fbPrimary,
        child: ClipOval(
          child: Image.network(
            widget.profileImage!,
            width: 44,
            height: 44,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Text(
                widget.userName.isNotEmpty
                    ? widget.userName[0].toUpperCase()
                    : '?',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ),
      );
    }

    // LOCAL ASSET IMAGE
    return CircleAvatar(
      radius: 22,
      backgroundColor: fbPrimary,
      child: ClipOval(
        child: Image.asset(
          widget.profileImage!,
          width: 44,
          height: 44,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Text(
              widget.userName.isNotEmpty
                  ? widget.userName[0].toUpperCase()
                  : '?',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            );
          },
        ),
      ),
    );
  }

  // IMAGE FALLBACK
  Widget imageFallback() {
    return Container(
      width: double.infinity,
      height: 250,
      color: const Color(0xFFF0F2F5),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.broken_image,
              size: 50,
              color: Colors.grey,
            ),
            SizedBox(height: 8),
            Text(
              'Unable to load image',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // POST IMAGE
  Widget buildPostImage() {
    if (widget.postImage == null ||
        widget.postImage!.isEmpty) {
      return const SizedBox.shrink();
    }

    // INTERNET IMAGE
    if (widget.postImage!.startsWith('http')) {
      return Image.network(
        widget.postImage!,
        width: double.infinity,
        height: 280,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }

          return Container(
            width: double.infinity,
            height: 280,
            color: const Color(0xFFF0F2F5),
            child: Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                    : null,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return imageFallback();
        },
      );
    }

    // LOCAL ASSET IMAGE
    return Image.asset(
      widget.postImage!,
      width: double.infinity,
      height: 280,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return imageFallback();
      },
    );
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.fromLTRB(5, 7, 5, 7),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CLICKABLE POST CONTENT
            InkWell(
              onTap: openDetailScreen,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // USER INFORMATION
                  Row(
                    children: [
                      buildProfileImage(),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.userName,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  widget.date,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.public,
                                  size: 12,
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.more_horiz),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // POST CONTENT
                  Text(
                    widget.postContent,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                    ),
                  ),

                  // OPTIONAL IMAGE OR PLACEHOLDER
                  if (widget.postImage != null &&
                      widget.postImage!.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: buildPostImage(),
                    ),
                  ] else if (widget.showPlaceholder) ...[
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      height: 250,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F2F5),
                        border: Border.all(
                          color: Colors.blueGrey,
                          width: 1,
                        ),
                      ),
                      child: CustomPaint(
                        painter: PlaceholderPainter(),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // LIKE, COMMENT AND SHARE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      isLiked = !isLiked;
                    });
                  },
                  icon: Icon(
                    isLiked
                        ? Icons.thumb_up
                        : Icons.thumb_up_alt_outlined,
                    size: 17,
                    color: fbPrimary,
                  ),
                  label: Text(
                    '${widget.numOfLikes + (isLiked ? 1 : 0)}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                    ),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      showComments = !showComments;
                    });
                  },
                  icon: const Icon(
                    Icons.comment,
                    size: 17,
                    color: fbDarkPrimary,
                  ),
                  label: const Text('Comment'),
                ),

                TextButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ready to share!'),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.redo,
                    size: 17,
                    color: fbDarkPrimary,
                  ),
                  label: const Text('Share'),
                ),
              ],
            ),

            // COMMENT INPUT
            Row(
              children: [
                const CircleAvatar(
                  radius: 15,
                  backgroundColor: Color(0xFFE7DDFB),
                  child: Icon(
                    Icons.person,
                    size: 18,
                    color: fbDarkPrimary,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: commentController,
                    onSubmitted: (_) => addComment(),
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      hintStyle: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF0F0F0),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      isDense: true,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: addComment,
                  icon: const Icon(
                    Icons.send,
                    size: 17,
                    color: fbPrimary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // VIEW COMMENTS
            GestureDetector(
              onTap: () {
                setState(() {
                  showComments = !showComments;
                });
              },
              child: Text(
                comments.isEmpty
                    ? 'View all comments'
                    : 'View all ${comments.length} comments',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            // COMMENTS
            if (showComments)
              ...comments.map(
                (comment) => Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F0F0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    comment,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// PLACEHOLDER DESIGN
class PlaceholderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blueGrey
      ..strokeWidth = 1;

    canvas.drawLine(
      Offset.zero,
      Offset(size.width, size.height),
      paint,
    );

    canvas.drawLine(
      Offset(size.width, 0),
      Offset(0, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
