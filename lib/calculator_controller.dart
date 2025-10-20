import 'dart:math';
import 'package:get/get.dart';

class CalculatorController extends GetxController {
  var splitType = "ratio".obs;
  var inputPower = "".obs;
  var splitRatio = "".obs;
  var splitPercentage = "".obs;
  var result = "".obs;

  void setSplitType(String type) => splitType.value = type;
  void setInputPower(String value) => inputPower.value = value.trim();
  void setSplitRatio(String value) => splitRatio.value = value.trim();
  void setSplitPercentage(String value) => splitPercentage.value = value.trim();

  /// Validates and performs optical power calculations.
  void calculatePower() {
    final power = double.tryParse(inputPower.value);
    if (power == null) return _setError("Please enter a valid input power (dBm).");

    if (splitType.value == "ratio") {
      final ratio = double.tryParse(splitRatio.value);
      if (ratio == null || ratio <= 1) {
        return _setError("Please enter a valid ratio greater than 1 (e.g., 4 for 1:4).");
      }
      final power1 = power + 10 * log(1 / ratio) / ln10;
      final power2 = power + 10 * log((ratio - 1) / ratio) / ln10;
      result.value =
      "Output Power (First Split): ${power1.toStringAsFixed(2)} dBm\n"
          "Output Power (Second Split): ${power2.toStringAsFixed(2)} dBm";
    } else {
      final percentage = double.tryParse(splitPercentage.value);
      if (percentage == null || percentage <= 0 || percentage >= 100) {
        return _setError("Enter a percentage between 1 and 99.");
      }
      final split1 = percentage / 100;
      final split2 = 1 - split1;
      final power1 = power + 10 * log(split1) / ln10;
      final power2 = power + 10 * log(split2) / ln10;
      result.value =
      "Output Power (First Split): ${power1.toStringAsFixed(2)} dBm\n"
          "Output Power (Second Split): ${power2.toStringAsFixed(2)} dBm";
    }
  }

  void _setError(String message) {
    result.value = message;
  }
}
