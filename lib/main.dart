import 'package:flutter/material.dart';
import 'package:marriagehallbooking/Presentation/AuthenticationScreen/Splashscreen.dart';
import 'package:marriagehallbooking/Presentation/Bookingscreen/calenderbookingscreen.dart';
import 'package:marriagehallbooking/Presentation/Home/Homescreen.dart';
import 'package:marriagehallbooking/Presentation/Payment/paymentscreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main()async {
   
  
  
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home:SplashScreen()));
}


// class FavoriteData {
//   static List<Item> favoriteItems = [];
// }