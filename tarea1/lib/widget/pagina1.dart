import 'package:flutter/material.dart';
import 'package:tarea1/widget/division.dart';
import 'package:tarea1/widget/multiplicacion.dart';
import 'package:tarea1/widget/pagina1.dart';
import 'package:tarea1/widget/resta.dart';
import 'package:tarea1/widget/suma.dart';

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return design();
  }
}

class design extends State<Pagina1> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text('TAREA', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 231, 117, 223),
      ),
      body: _index == 0
          ? Suma()
          : (_index == 1
                ? Resta()
                : _index == 2
                ? Multiplicacion()
                : _index == 3
                ? Division()
                : null),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 231, 117, 223),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Suma'),
          BottomNavigationBarItem(icon: Icon(Icons.remove), label: 'Resta'),
          BottomNavigationBarItem(
            icon: Icon(Icons.clear),
            label: 'Multiplicación',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'División',
          ),
        ],
        currentIndex: _index,
        selectedItemColor: Colors.purpleAccent,
        onTap: (index) {
          setState(() {
            _index = index;
          });
        },
      ),
    );
  }
}
