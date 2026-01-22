import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecretFileView extends StatelessWidget {
  const SecretFileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Secret Area")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Get.toNamed('/set-pin'),
              child: const Text("Set PIN"),
            ),
            ElevatedButton(
              onPressed: () => Get.toNamed('/change-pin'),
              child: const Text("Change PIN"),
            ),
          ],
        ),
      ),
    );
  }
}
