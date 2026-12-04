
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ingalla_mobprog/screens/detail_screen.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.avatarImage,
    this.imageUrl = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String avatarImage;
  final String imageUrl;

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
      likes += isLiked ? 1 : -1;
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

    final image = widget.avatarImage.startsWith('http')
        ? Image.network(
            widget.avatarImage,
            width: 44.w,
            height: 44.w,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person),
          )
        : Image.asset(
            widget.avatarImage,
            width: 44.w,
            height: 44.w,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person),
          );

    return CircleAvatar(
      radius: 22.r,
      backgroundColor: Colors.grey[300],
      child: ClipOval(child: image),
    );
  }

  Widget postImage() {
    if (widget.imageUrl.isEmpty) {
      return const SizedBox.shrink();
    }

    final image = widget.imageUrl.startsWith('http')
        ? Image.network(
            widget.imageUrl,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox.shrink(),
          )
        : Image.asset(
            widget.imageUrl,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox.shrink(),
          );

    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: image,
    );
  }

  void openDetailScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: likes,
          imageUrl: widget.imageUrl,
          profileImageUrl: widget.avatarImage,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.all(8.w),
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: openDetailScreen,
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

              // POST PHOTO
              postImage(),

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

              // LIKE, COMMENT, SHARE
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
      ),
    );
  }
}
