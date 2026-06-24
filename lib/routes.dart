

// We use name route
// All our routes will be available here
import 'package:flutter/cupertino.dart';
import 'package:project1/screens/forgot_password_screen.dart';
import 'package:project1/screens/home.dart';
import 'package:project1/screens/my_post.dart';
import 'package:project1/screens/profile.dart';
import 'package:project1/screens/sign_in.dart';
import 'package:project1/screens/sign_up.dart';
import 'package:project1/screens/splash.dart';
import 'package:project1/screens/upload_screen.dart';

final Map<String, WidgetBuilder> routes = {
  SplashScreen.routeName: (context) => const SplashScreen(),
  SignInScreen.routeName: (context) => const SignInScreen(),
  SignUpScreen.routeName: (context) => const SignUpScreen(),
  HomeScreen.routeName: (context) => HomeScreen(),
  UploadItem.routeName: (context) => const UploadItem(),
  ProfileScreen.routeName: (context) => const ProfileScreen(),
  PostScreen.routeName: (context) => const PostScreen(),
  ForgotPasswordScreen.routeName: (context) => const ForgotPasswordScreen(),
};




