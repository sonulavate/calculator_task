import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pin_controller.dart';

class PinChangeView extends StatelessWidget {
  PinChangeView({super.key});

  final PinController pinCtrl = Get.find<PinController>();
  final TextEditingController oldPinCtrl = TextEditingController();
  final TextEditingController newPinCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: const Text("Change PIN"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// 🔁 ICON
                const Icon(Icons.lock_reset, size: 60, color: Colors.orange),

                const SizedBox(height: 16),

                /// 📝 TITLE
                const Text(
                  "Update Security PIN",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Enter your old PIN and set a new one",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 24),

                /// 🔐 OLD PIN
                TextField(
                  controller: oldPinCtrl,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Old PIN",
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                /// 🔐 NEW PIN
                TextField(
                  controller: newPinCtrl,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "New PIN",
                    prefixIcon: const Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                /// 🔁 UPDATE BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      final int? oldPin = int.tryParse(oldPinCtrl.text);
                      final int? newPin = int.tryParse(newPinCtrl.text);

                      if (oldPin == null || newPin == null) {
                        Get.snackbar("Error", "PIN must be numeric");
                        return;
                      }

                      final bool success = pinCtrl.changePin(
                        oldPin: oldPin,
                        newPin: newPin,
                      );

                      if (success) {
                        Get.snackbar(
                          "Success",
                          "PIN changed successfully",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                        Get.back();
                      } else {
                        Get.snackbar(
                          "Error",
                          "Old PIN is incorrect",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      }
                    },
                    child: const Text(
                      "Update PIN",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
