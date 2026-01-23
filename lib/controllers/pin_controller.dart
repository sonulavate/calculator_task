import 'package:get/get.dart';

class PinController extends GetxController {
  var pin = 0.obs;
  var isPinSet = false.obs;

  /// ✅ SET NEW PIN
  void setPin(int newPin) {
    pin.value = newPin;
    isPinSet.value = true;

    // 🔍 DEBUG LOG
    print("PIN SET: $newPin");
  }

  /// ✅ VERIFY PIN
  bool verify(int value) => isPinSet.value && value == pin.value;

  /// 🔁 CHANGE PIN (OLD → NEW)
  /// 🔹 Old PIN verify होईल
  /// 🔹 Hidden files SAFE राहतील
  /// 🔹 Same hidden vault new PIN ला open होईल
  bool changePin({required int oldPin, required int newPin}) {
    if (verify(oldPin)) {
      pin.value = newPin;
      print("PIN CHANGED: $oldPin → $newPin");
      return true;
    }
    return false;
  }

  /// 🔐 FIXED STORAGE KEY
  /// 📌 PIN change झाला तरी data change होणार नाही
  String get storageKey => 'hidden_gallery';
}