import 'dart:math';
import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  Color _currentColor = Colors.blue;
  final List<Color> _color = [
    Colors.red,
    Colors.green,
    Colors.yellow,
    Colors.purple,
  ];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _currentColor = Colors.blue;
  }

  void _changeColor() {
    setState(() {
      _currentColor = _color[_random.nextInt(_color.length)];
    });
  }

  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      child: Container(
        alignment: Alignment.center,
        color: _currentColor,
        child: Text('Tap me'),
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }
}