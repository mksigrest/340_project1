import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: project1()
    );
  }
}

class project1 extends StatefulWidget {
  const project1({super.key});

  @override
  State<project1> createState() => _project1State();
}

class _project1State extends State<project1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TREES AND WOOD"),
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: SvgPicture.asset(
            'assets/images/pickaxe.svg'
          )
        )
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image(
                image: AssetImage('assets/images/oaktree.png'),
                width: double.infinity,
                height: 500,
              ),
            Container(
              color: Color(0xFF868686),
              child: Text("The Oak Tree")
            ),
            buildItem(context)
          ]
        ),
      ),
    );
  }

  Row buildItem(BuildContext context) {
    return Row(
            children: [
              InkWell(
                onTap:() {
                  showDialog(context: context, builder: (context) {
                    return AlertDialog(
                      title: Text("Alert Title"),
                      content: Text("Alert Text")
                    );
                  });
                },
                child: Image(
                  image: AssetImage('assets/images/chest'),
                  width: 50,
                  height: 50,
                ),
              ),
              Container(height: 50, width: 350, child: SingleChildScrollView(child: Text("lorem")))
            ],
          );
  }
}