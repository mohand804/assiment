import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

List<String> moList = ["mohand", "omar", "saber"];

class _MyAppState extends State<MyApp> {
  String? selectedFilter;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('My App')),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SegmentedButton<String?>(
              segments: [
                ButtonSegment<String?>(value: null, label: Text('none')),
                ButtonSegment<String?>(value: 'single', label: Text('single')),
                ButtonSegment<String?>(value: 'double', label: Text('double')),
              ],
              selected: {selectedFilter},
              onSelectionChanged: (Set<String?> newSelection) {
                final selected = newSelection.first;
                setState(() {
                  selectedFilter = selected;
                });
              },
            ),
            Chip(label: const Text('Aaron Burr')),
            Autocomplete<String>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text == '') {
                  return const Iterable<String>.empty();
                }
                return moList.where((element) {
                  return element.toLowerCase().contains(
                    textEditingValue.text.toLowerCase(),
                  );
                });
              },
            ),
            Draggable<String>(
              feedback: Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(color: Colors.black),
              ),
              childWhenDragging: Container(
                height: 150,
                width: 150,
                color: Colors.black,
              ),
              child: Container(height: 150, width: 150, color: Colors.black),
            ),
            InteractiveViewer(
              boundaryMargin: const EdgeInsets.all(20.0),

              child: Container(height: 300, width: 300, color: Colors.amber),
            ),
            Expanded(
              child: FractionallySizedBox(
                widthFactor: 0.5,
                heightFactor: 0.3,
                alignment: Alignment.center,
                child: Container(color: Colors.red),
              ),
            ),
            ColoredBox(
              color: Colors.black,
              child: Transform(
                alignment: Alignment.topRight,
                transform: Matrix4.skewY(0.2)..rotateZ(-math.pi / 80.0),
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  color: const Color(0xFFE8581C),
                  child: const Text('Apartment for rent!'),
                ),
              ),
            ),
            SizedBox(height: 40),
            Container(
              color: Colors.blue,
              child: SizedOverflowBox(
                size: Size(100, 100),
                child: Container(width: 150, height: 150, color: Colors.red),
              ),
            ),
            Expanded(
              child: OverflowBox(
                minWidth: 0,
                maxWidth: double.infinity,
                minHeight: 0,
                maxHeight: double.infinity,
                child: Container(width: 50, height: 50, color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
