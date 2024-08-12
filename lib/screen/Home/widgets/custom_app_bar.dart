import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/core/constant/all_images.dart';
import 'package:memo_chat/core/theme/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  context.push('/search');
                },
                child: SvgPicture.asset(
                  Assets.imagesSvgsSearchSvgrepoCom,
                  width: 25.w,
                  height: 25.h,
                  color: ColorsManger.onPrimaryColor,
                ),
              ),
              SizedBox(width: 10.w),
              GestureDetector(
                onTap: () {
                  context.push('/login');
                },
                child: SvgPicture.asset(
                  Assets.imagesSvgsLogin2SvgrepoCom,
                  width: 25.w,
                  height: 25.h,
                  color: ColorsManger.onPrimaryColor,
                ),
              ),
            ],
          ),
        )
      ],
      title: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            SvgPicture.asset(
              Assets.imagesSvgsNotesSvgrepoCom,
              width: 25.w,
              height: 25.h,
              color: ColorsManger.onPrimaryColor,
            ),
            SizedBox(width: 10.w),
            Text(
              title,
              style: TextStyle(
                color: ColorsManger.onPrimaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 20.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
