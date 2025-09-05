import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:start_end_project/feature/Auth/data/data_auth.dart';
import 'package:start_end_project/feature/fav/fav_cubit/fav_cubit.dart';
import 'package:start_end_project/feature/home/model/lap_data.dart';

import 'Splash_Screen.dart';
import 'feature/Auth/cubit/auth_cubit.dart';
import 'feature/Auth/view/screens/camera.dart';
import 'feature/Auth/view/screens/login.dart';
import 'feature/Auth/view/screens/register.dart';
import 'feature/cart/cubit/card_cubit.dart';
import 'feature/cart/data/dataa.dart';
import 'feature/fav/data_fav/data_fav.dart';
import 'feature/home/cubit/lap_cubit.dart';
import 'feature/cart/screen/cart_screen.dart';
import 'feature/home/view/screen/home_screen.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

main() {
  // LabData lab = LabData();
  // lab.getLabData();
  // CartData cart = CartData();
  // cart.getCartData();
  // AuthData.regestereData();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
          LapCubit()
            ..getDataCubit(),
        ),
        BlocProvider(
          create: (context) => FavCubit().. getFavoriteCubit(),
        ),
        BlocProvider(
          create: (context) => CardCubit()..getCardCubit(),
        ),
        BlocProvider(
          create: (context) => AuthCubit()),

      ],
      child: MaterialApp(home: SplashScreen(),),
    );
  }
}
