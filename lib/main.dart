import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyHomePage(),
  ));
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff181A1B),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFF303234),
                    minimumSize: Size(100, 80),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: Text(
                    '1',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {},
                ),
                SizedBox(width: 15), // Spacing between buttons
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFF303234),
                    minimumSize: Size(100, 80),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: Text(
                    '2',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {},
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFF303234),
                    minimumSize: Size(100, 80),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: Text(
                    '3',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {},
                ),
                SizedBox(width: 15), // Spacing between buttons
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFF303234),
                    minimumSize: Size(100, 80),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: Text(
                    '4',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {},
                ),
              ],
            ),
            SizedBox(
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }
}
