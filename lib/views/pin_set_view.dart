import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pin_controller.dart';
import 'pin_change_view.dart';

class PinSetView extends StatelessWidget {
  PinSetView({super.key});

  final PinController pinCtrl = Get.find<PinController>();
  final TextEditingController pin = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: const Text("Security PIN"),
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
                /// 🔒 ICON
                const Icon(Icons.lock_outline, size: 60, color: Colors.blue),

                const SizedBox(height: 16),

                /// 📝 TITLE
                const Text(
                  "Set Your PIN",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  "This PIN will protect your hidden content",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 24),

                /// 🔢 PIN INPUT
                TextField(
                  controller: pin,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  maxLength: 6,
                  decoration: InputDecoration(
                    labelText: "Enter PIN",
                    counterText: "",
                    prefixIcon: const Icon(Icons.pin),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                /// 💾 SAVE BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      if (pin.text.isEmpty) {
                        Get.snackbar("Error", "Please enter PIN");
                        return;
                      }

                      final int? value = int.tryParse(pin.text);
                      if (value == null) {
                        Get.snackbar("Error", "PIN must be a number");
                        return;
                      }

                      pinCtrl.setPin(value);

                      Get.snackbar(
                        "Saved",
                        "PIN Set Successfully",
                        snackPosition: SnackPosition.BOTTOM,
                        duration: const Duration(seconds: 2),
                      );

                      await Future.delayed(const Duration(milliseconds: 600));
                      Get.back();
                    },
                    child: const Text(
                      "Save PIN",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                /// 🔁 CHANGE PIN
                TextButton.icon(
                  onPressed: () {
                    Get.to(() => PinChangeView());
                  },
                  icon: const Icon(Icons.lock_reset),
                  label: const Text("Change PIN"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
