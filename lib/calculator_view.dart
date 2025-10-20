import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'calculator_controller.dart';

class CalculatorView extends StatelessWidget {
  const CalculatorView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CalculatorController());

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF9),
      appBar: AppBar(
        title: const Text('Tiger Net Fiber Calculator'),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Obx(
              () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              TextField(
                keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: "Input Power (dBm)",
                  hintText: "e.g., 10",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: controller.setInputPower,
              ),
              const SizedBox(height: 20),

              Text(
                "Select Split Type:",
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade800),
              ),
              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                value: controller.splitType.value,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                      value: "ratio", child: Text("Splitter Ratio (1:n)")),
                  DropdownMenuItem(
                      value: "percentage", child: Text("Split Percentage (%)")),
                ],
                onChanged: (value) {
                  if (value != null) controller.setSplitType(value);
                },
              ),
              const SizedBox(height: 20),

              // Dynamic Input
              if (controller.splitType.value == "ratio")
                TextField(
                  keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: "Enter Split Ratio (e.g., 4 for 1:4)",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: controller.setSplitRatio,
                )
              else
                TextField(
                  keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: "Enter Split Percentage (e.g., 70)",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: controller.setSplitPercentage,
                ),

              const SizedBox(height: 28),

              // Calculate button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    controller.calculatePower();
                    _showResultDialog(context, controller.result.value);
                  },
                  icon: const Icon(Icons.calculate_outlined, color: Colors.white),
                  label: const Text(
                    "Calculate",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Divider(thickness: 1, color: Colors.grey.shade300),
              const SizedBox(height: 12),

              // Footer with clickable links
              Center(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () => _openUrl("https://www.shafacode.com"),
                      child: const Text(
                        "Developed by ShafaCode",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    GestureDetector(
                      onTap: () => _openUrl(
                          "https://www.facebook.com/Nayem.360?_rdc=1&_rdr#"),
                      child: const Text(
                        "Facebook Profile",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _showResultDialog(BuildContext context, String result) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Calculation Result",
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text(
          result,
          style: const TextStyle(fontSize: 15),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("OK",
                style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }


  void _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar("Error", "Could not open $url");
    }
  }
}
