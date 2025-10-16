import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tarea1/widget/division.dart';

class Division extends StatefulWidget {
  const Division({super.key});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return Body();
  }
}

class Body extends State<Division> {
  final TextEditingController di1 = TextEditingController();
  final TextEditingController di2 = TextEditingController();

  final _formkey = GlobalKey<FormState>();
  double divi = 0;

  String? aplicarValidacion(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'Campo vacío';
    }
    final exp = RegExp(r'^[0-9]+$');
    if (!exp.hasMatch(valor)) {
      return 'Ingresa solo números';
    }
    return null;
  }

  void div() {
    final d1 = double.tryParse(di1.text) ?? 0;
    final d2 = double.tryParse(di2.text) ?? 0;

    setState(() {
      divi = d1 / d2;
    });
    if (_formkey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Dato correcto')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('ERROR')));
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Form(
              key: _formkey,
              child: TextFormField(
                controller: di1,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^[0-9]+$')),
                ],
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Ingresa un número',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: TextFormField(
              controller: di2,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^[0-9]+$')),
              ],
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                labelText: 'Ingresa un número',
                border: OutlineInputBorder(),
              ),
              validator: aplicarValidacion,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (div), child: Text('/')),
          ),
          SizedBox(height: 16),
          Text('El resultado es: $divi', style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
