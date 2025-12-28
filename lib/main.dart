import 'package:flutter/material.dart';
import 'package:sensor/explorer_tool.dart';
import 'package:sensor/light_meter.dart';
import 'package:sensor/motion_tracker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MotionTracker()),
                );
              },
              child: Text("TH1: Máy Đo Chuyển Động"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ExplorerTool()),
                );
              },
              child: Text("TH2: Nhà Thám Hiểm"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LightMeter()),
                );
              },
              child: Text("TH3: Cảm biến Ánh sáng"),
            ),
          ],
        ),
      ),
    );
  }
}
