import 'package:get/get.dart';
import 'pin_controller.dart';

class CalculatorController extends GetxController {
  var expression = ''.obs;
  var result = '0'.obs;

  /// ⭐ ADD THIS (UI साठी)
  var selectedOperator = ''.obs;

  int? _first;
  String? _operator;

  final PinController pinCtrl = Get.find<PinController>();

  void onButtonPress(String value) {
    if (value == 'C') {
      _clear();
      return;
    }

    if (_isOperator(value)) {
      _setOperator(value);
      return;
    }

    if (value == '=') {
      _calculate();
      return;
    }

    _appendNumber(value);
  }

  void _appendNumber(String num) {
    expression.value += num;
  }

  void _setOperator(String op) {
    if (expression.value.isEmpty) return;

    _first = int.parse(expression.value);
    _operator = op;

    /// ⭐ UI highlight साठी
    selectedOperator.value = op;

    expression.value = '';
  }

  void _calculate() {
    if (_first == null || _operator == null || expression.value.isEmpty) return;

    final second = int.parse(expression.value);
    int res = 0;

    switch (_operator) {
      case '+':
        res = _first! + second;
        break;
      case '-':
        res = _first! - second;
        break;
      case '*':
        res = _first! * second;
        break;
      case '/':
        if (second != 0) res = _first! ~/ second;
        break;
    }

    result.value = res.toString();

    /// 🔐 RESULT == PIN → OPEN HIDDEN
    if (pinCtrl.verify(res)) {
      Get.toNamed('/hidden');
    }

    /// ⭐ reset operator highlight
    selectedOperator.value = '';

    expression.value = '';
    _first = null;
    _operator = null;
  }

  void _clear() {
    expression.value = '';
    result.value = '0';
    _first = null;
    _operator = null;

    /// ⭐ reset highlight
    selectedOperator.value = '';
  }

  bool _isOperator(String v) => '+-*/'.contains(v);
}