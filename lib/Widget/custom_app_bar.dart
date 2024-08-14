import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/core/constant/all_images.dart';

class CustomAppBarPublic extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const CustomAppBarPublic({required this.title, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      leading: IconButton(
        icon: SvgPicture.asset(
          Assets.imagesSvgsArrowIosBackOutlineSvgrepoCom,
        ),
        onPressed: () {
          context.pop();
        },
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
