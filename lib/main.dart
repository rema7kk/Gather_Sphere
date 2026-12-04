import 'dart:developer';

import 'package:cloudinary_dart/cloudinary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/splash_screen.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/main/controllers/user_data_controller.dart';
import 'firebase_options.dart';
import 'loading_controller.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // -- initialize SharedPreferences instance
  await Get.putAsync(() => SharedPreferences.getInstance());

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    Get.put(LoadingController(), permanent: true);
    Get.put(UserDataController(), permanent: true);

    return ScreenUtilInit(
      designSize: const Size(392, 802),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_ , child) {
        log('--- Device Screen Size: width: ${ScreenUtil().screenWidth} height: ${ScreenUtil().screenHeight}');
        return GetMaterialApp(
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0XFFF16E00)),
            primaryColor: const Color(0XFFF16E00),
            scaffoldBackgroundColor: Colors.white,
            useMaterial3: true,
            fontFamily: 'Poppins',
          ),
          builder: (context, child) {
            final loadingController = Get.find<LoadingController>();
            return Stack(
              children: [
                child!,
                Obx(() {
                  if (loadingController.isLoading.value) {
                    return Card(
                      elevation: 0,
                      margin: EdgeInsets.zero,
                      color: Colors.black.withOpacity(0.5),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(color: Theme.of(context).primaryColor),
                            
                            40.verticalSpace,
                            Text('Loading...', style: TextStyle(fontSize: 21.sp, color: Colors.white)),
                            
                            10.verticalSpace,
                            // TextButton(onPressed: () { loadingController.hideLoading();}, child: const Text('Cancel', style: TextStyle(color: Colors.white))),
                          ],
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }),
              ],
            );
          },
          home: child,
        );
      },
      // child: const MyHomePage(title: 'Flutter Demo Home Page'),
      
      child: const SplashScreen(),
      // child: const CreateEventScreen(),
    );
  }
}