import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:memo_chat/core/constant/all_images.dart';
import 'package:memo_chat/core/theme/colors.dart';

class ChatListTile extends StatelessWidget {
  final String chatName;
  final String lastNote;
  final String time;  // متغير جديد للوقت
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const ChatListTile({
    required this.chatName,
    required this.lastNote,
    required this.time,  // أضف الوقت كمعامل
    required this.onEdit,
    required this.onDelete,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5.h),
        decoration: BoxDecoration(
          color: ColorsManger.primaryColor.withOpacity(0.3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: const Color(0xFF25D366),
            child: Text(
              chatName[0].toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(
            chatName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          subtitle: Text(
            lastNote.split('|').first,  // عرض النص فقط بدون الوقت
            style: const TextStyle(color: Colors.grey),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                time,  // عرض الوقت هنا
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                      onTap: onEdit,
                      child: SvgPicture.asset(
                        Assets.imagesSvgsEdit4SvgrepoCom,
                        color: const Color(
                          0xFF075E54,
                        ),
                        width: 25.w,
                        height: 25.h,
                      )),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: onDelete,
                    child: SvgPicture.asset(
                      Assets.imagesSvgsDelete2SvgrepoCom,
                      color: const Color(0xFF075E54),
                      width: 25.w,
                      height: 25.h,
                    ),
                  ),
                ],
              ),
            ],
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
