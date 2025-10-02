import 'package:flutter/material.dart';

class PhysicsPage extends StatefulWidget {
  @override
  _PhysicsPageState createState() => _PhysicsPageState();
}

class _PhysicsPageState extends State<PhysicsPage> {
  final List<Color> balls = [Colors.red, Colors.green, Colors.blue];
  final Map<Color, bool> matched = {
    Colors.red: false,
    Colors.green: false,
    Colors.blue: false,
  };

  void _showSnack(BuildContext context, String text, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: color,
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Drag the Balls"),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // الكرات
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: balls.map((color) {
              return Draggable<Color>(
                data: color,
                feedback: _buildBall(color, 60, withShadow: true),
                childWhenDragging: _buildBall(color.withOpacity(0.3), 50),
                child: matched[color]!
                    ? _buildBall(Colors.grey, 50)
                    : _buildBall(color, 50),
              );
            }).toList(),
          ),

          // الصناديق
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: balls.map((color) {
              return DragTarget<Color>(
                onWillAccept: (data) => true, // يقبل أي لون مبدئياً
                onAccept: (data) {
                  if (data == color) {
                    setState(() {
                      matched[color] = true;
                    });
                    _showSnack(context, "Correct! 🎉", Colors.green);
                  } else {
                    _showSnack(context, "Wrong Match ❌", Colors.red);
                  }
                },
                builder: (context, candidateData, rejectedData) {
                  return Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: matched[color]!
                          ? color.withOpacity(0.3)
                          : color.withOpacity(0.1),
                      border: Border.all(
                        color: color,
                        width: candidateData.isNotEmpty ? 5 : 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Icon(
                        matched[color]! ? Icons.check : Icons.inbox,
                        color: color,
                        size: 30,
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBall(Color color, double size, {bool withShadow = false}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: withShadow
            ? [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(2, 2),
                )
              ]
            : [],
      ),
    );
  }
}