import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:memo_chat/core/theme/colors.dart';

class FontStylesManger {
  static TextStyle appBarFont24 = TextStyle(
      fontSize: 20.sp,
      fontWeight: FontWeight.w600,
      color: ColorsManger.onPrimaryColor);

  static TextStyle subtitleFont20 = TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
      color: ColorsManger.primaryColor);

  static TextStyle bodyFont18 = TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.normal,
      color: ColorsManger.primaryColor);
}
