import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';

class Loading extends StatelessWidget {
  const Loading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: LoadingIndicator(
        indicatorType: Indicator.ballZigZag,
        strokeWidth: 4.0,
      ),
    );
  }
}
