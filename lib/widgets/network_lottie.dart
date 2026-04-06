import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

class NetworkError extends StatefulWidget {
  const NetworkError({super.key});

  @override
  State<NetworkError> createState() => _NetworkErrorState();
}

class _NetworkErrorState extends State<NetworkError> {
  @override
  Widget build(BuildContext context) {
    return Center(
      // disconnected
      child: Lottie.asset(
        'assets/animation/Animation - 1750758798601.json',
        width: 200,
        fit: BoxFit.contain,
      ),
    );
  }
}
