
import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // Timer(
    //   const Duration(seconds: 3),
    //   () {
    //     // Navigator.pushReplacement(
    //     //   context,
    //     //   MaterialPageRoute(builder: (context) => ChatScreen()),
    //     // );
    //   },
    // );

    return Scaffold(
      backgroundColor: Color(0xFF000000),
      body: Container(
        decoration: BoxDecoration(
            // gradient: kprimaryColor(),
            ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(
                flex: 1,
              ),
              CircleAvatar(
                backgroundColor: const Color(0xFFFFB800),
                maxRadius: 60,
                child: SizedBox(
                  height: 115,
                  width: 115,
                  child: Image.asset(
                    'asset/images/8.png',
                    // height: 100,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Loading ... ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              // SizedBox(height: 40),
              Spacer(
                flex: 1,
              ),
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
