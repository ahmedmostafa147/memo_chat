import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:memo_chat/core/App%20Routing/app_router.dart';
import 'package:memo_chat/core/theme/theme.dart';
import 'package:memo_chat/cubit/user_cubit.dart';

class MemoChat extends StatelessWidget {
  const MemoChat({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<UserCubit>(create: (_) => UserCubit()),
          ],
          child: MaterialApp.router(
            title: 'Memo Chat',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.system,
            routerConfig: router,
            debugShowCheckedModeBanner: false,
            
          ),
        );
      },
    );
  }
}