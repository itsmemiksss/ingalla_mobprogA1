
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likes;
  bool isLiked = false;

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

  Widget buildProfileImage() {
    if (widget.profileImageUrl.isEmpty) {
      return CircleAvatar(
        radius: 23.r,
        backgroundColor: Colors.grey.shade300,
        child: const Icon(Icons.person),
      );
    }

    final image = widget.profileImageUrl.startsWith('http')
        ? Image.network(
            widget.profileImageUrl,
            width: 46.w,
            height: 46.w,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person),
          )
        : Image.asset(
            widget.profileImageUrl,
            width: 46.w,
            height: 46.w,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person),
          );

    return CircleAvatar(
      radius: 23.r,
      backgroundColor: Colors.grey.shade300,
      child: ClipOval(child: image),
    );
  }

  Widget buildPostImage() {
    if (widget.imageUrl.isEmpty) {
      return const SizedBox.shrink();
    }

    if (widget.imageUrl.startsWith('http')) {
      return Image.network(
        widget.imageUrl,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            const SizedBox.shrink(),
      );
    }

    return Image.asset(
      widget.imageUrl,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) =>
          const SizedBox.shrink(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        centerTitle: true,
        title: Text(
          widget.userName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // POST IMAGE
            buildPostImage(),

            // PROFILE INFORMATION
            Padding(
              padding: EdgeInsets.all(15.w),
              child: Row(
                children: [
                  buildProfileImage(),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.userName,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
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
                  const Icon(Icons.more_horiz),
                ],
              ),
            ),

            // POST CONTENT
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Text(
                widget.postContent,
                style: TextStyle(fontSize: 15.sp),
              ),
            ),

            SizedBox(height: 15.h),
            const Divider(),

            // LIKE COUNT
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 15.w,
                vertical: 8.h,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.thumb_up,
                    color: Colors.blue,
                    size: 18,
                  ),
                  SizedBox(width: 6.w),
                  Text('$likes'),
                ],
              ),
            ),

            const Divider(),

            // LIKE, COMMENT, SHARE BUTTONS
            Padding(
              padding: EdgeInsets.symmetric(vertical: 5.h),
              child: Row(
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
            ),
          ],
        ),
      ),
    );
  }
}
