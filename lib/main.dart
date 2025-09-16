import 'package:flutter/material.dart';

void main() {
  runApp(HelloFlutter());
}

class HelloFlutter extends StatefulWidget {
  const HelloFlutter({super.key});

  @override
  State<HelloFlutter> createState() => _HelloFlutterState();
}

class StyledText extends StatelessWidget {
  const StyledText(this.txt, {super.key});

  final String txt;

  @override
  Widget build(BuildContext context) {
    return Text(
      style: TextStyle(
        fontStyle: FontStyle.italic,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      txt,
    );
  }
}

class _HelloFlutterState extends State<HelloFlutter> {
  String txt = 'Hello World!';

  void changeText() {
    setState(() {
      txt = txt == 'Hello World!' ? 'Hello Flutter' : 'Hello World! ';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: StyledText('Hello Flutter'),
          backgroundColor: Colors.blueGrey,
        ),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange), onPressed: changeText, child: StyledText('Change Text')),
              Container(
                color: Colors.blueGrey,
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.all(5),
                child: StyledText(txt),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
