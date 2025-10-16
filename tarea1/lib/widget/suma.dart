import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tarea1/widget/suma.dart';

class Suma extends StatefulWidget {
  const Suma({super.key});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return Body();
  }
}

class Body extends State<Suma> {
  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();

  final _formkey = GlobalKey<FormState>();
  double res = 0;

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

  void sumas() {
    final numeros1 = double.tryParse(num1.text) ?? 0;
    final numeros2 = double.tryParse(num2.text) ?? 0;

    setState(() {
      res = numeros1 + numeros2;
    });
    if (_formkey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Dato correcto')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error')));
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
                controller: num1,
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
              controller: num2,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^[0-9]+$')),
              ],
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                labelText: 'Ingresa otro número',
                border: OutlineInputBorder(),
              ),
              validator: aplicarValidacion,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (sumas), child: Text('+')),
          ),
          SizedBox(height: 16),
          Text('El resultado es: $res', style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
