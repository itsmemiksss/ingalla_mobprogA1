import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.avatarImage,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String avatarImage;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;

  late int likes;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;

      if (isLiked) {
        likes++;
      } else {
        likes--;
      }
    });
  }

  Widget profileImage() {
    if (widget.avatarImage.isEmpty) {
      return CircleAvatar(
        radius: 22.r,
        backgroundColor: Colors.grey[300],
        child: const Icon(Icons.person),
      );
    }

    return CircleAvatar(
      radius: 22.r,
      backgroundColor: Colors.grey[300],
      backgroundImage: NetworkImage(widget.avatarImage),
      onBackgroundImageError: (exception, stackTrace) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.all(8.w),
      elevation: 1,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // POST HEADER
            Row(
              children: [
                profileImage(),

                SizedBox(width: 10.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      Text(
                        widget.date,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                ),
              ],
            ),

            SizedBox(height: 15.h),

            // POST CONTENT
            Text(
              widget.postContent,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 15.h),

            // LIKES
            Row(
              children: [
                Icon(
                  Icons.thumb_up,
                  color: Colors.blue,
                  size: 18.sp,
                ),

                SizedBox(width: 5.w),

                Text(
                  likes.toString(),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),

            const Divider(),

            // LIKE, COMMENT, SHARE BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: toggleLike,
                  icon: Icon(
                    isLiked
                        ? Icons.thumb_up
                        : Icons.thumb_up_alt_outlined,
                    color: isLiked ? Colors.blue : Colors.grey,
                  ),
                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: isLiked ? Colors.blue : Colors.grey,
                    ),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.comment_outlined,
                    color: Colors.grey,
                  ),
                  label: const Text(
                    'Comment',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.share_outlined,
                    color: Colors.grey,
                  ),
                  label: const Text(
                    'Share',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}