import 'package:flutter/material.dart';
import 'package:newpro9/layout/home_layout.dart';
import 'package:newpro9/modules/BMI/BMI_Screen.dart';
import 'package:newpro9/modules/home/Home_Screen.dart';
import 'package:flutter/gestures.dart';
import 'package:newpro9/modules/login/Login_screen.dart' show Login_screen;
import 'package:newpro9/modules/counter/counter_screen.dart';
import 'package:newpro9/modules/messenger/messenger_screen.dart';
import 'package:newpro9/modules/users/users_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'modules/counter/counter_screen.dart';
import 'modules/counter/cubit/cubit.dart';

class MyCustomScrollBehavior extends MaterialScrollBehavior {  //  main
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,  //
  };
}

void main()  {
  runApp(MyApp());
}


class MyApp extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      scrollBehavior: MyCustomScrollBehavior(),
      home: HomeLayout(),
    );

  }
}
