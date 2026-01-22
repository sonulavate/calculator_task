import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/pin_controller.dart';
import 'views/calculator_view.dart';
import 'views/pin_set_view.dart';
import 'views/hidden_view.dart';

void main() {
  Get.put(PinController(), permanent: true); // 🔥 MUST
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => CalculatorView()),
        GetPage(name: '/set-pin', page: () => PinSetView()),
        GetPage(name: '/hidden', page: () => const HiddenView()),
      ],
    );
  }
}
