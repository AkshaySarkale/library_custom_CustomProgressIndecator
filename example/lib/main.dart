import 'package:flutter/material.dart';
import 'package:library_flutter_custom_progress_indicator/library_flutter_custom_progress_indicator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Custom Progress Indicator Example')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Circular Progress'),
              const SizedBox(height: 20),
              CustomProgressIndicator.circular(
                value: 0.7,
                showPercentage: true,
                showSuccessBurst: true,
                movingWidget: const Icon(Icons.star, color: Colors.amber, size: 20),
              ),
              const SizedBox(height: 40),
              const Text('Linear Progress'),
              const SizedBox(height: 20),
              CustomProgressIndicator.linear(
                value: 0.5,
                gradient: const LinearGradient(colors: [Colors.blue, Colors.purple]),
                borderRadius: BorderRadius.circular(10),
                showSuccessBurst: true,
                movingWidget: const Icon(Icons.rocket, color: Colors.red),
              ),
              const SizedBox(height: 40),
              const Text('Direct use of Internal Widgets'),
              const SizedBox(height: 20),
              const CustomCircularProgress(
                value: 0.3,
                color: Colors.green,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
