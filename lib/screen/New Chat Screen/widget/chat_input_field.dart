import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:memo_chat/core/constant/all_images.dart';
import 'package:memo_chat/core/theme/colors.dart';

class ChatNameInputField extends StatelessWidget {
  final TextEditingController controller;
  const ChatNameInputField({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          CircleAvatar(
            radius: 25.0.r,
            backgroundColor: ColorsManger.primaryColor,
            child: SvgPicture.asset(
              Assets.imagesSvgsCameraAddSvgrepoCom,
              width: 25.0.w,
              height: 25.0.h,
              color: ColorsManger.onPrimaryColor,
            ),
          ),
          const SizedBox(width: 8.0),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: FocusNode(),
              decoration: const InputDecoration(
                labelText: 'Chat Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8.0),
          IconButton.outlined(
              onPressed: () {
                controller.clear();
              },
              icon: const Icon(Icons.clear,
                  color: ColorsManger.primaryColor, size: 25.0))
        ],
      ),
    );
  }
}
