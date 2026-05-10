import 'package:flutter/material.dart';

class NoweatherData extends StatelessWidget {
  const NoweatherData({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'there is no weather 😔 start',
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
            Text(
              'searching now 🔍',
              style: TextStyle(color: Colors.black, fontSize: 23),
            ),
          ],
        ),
      ),
    );
  }
}
