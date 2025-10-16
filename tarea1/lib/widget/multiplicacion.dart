import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tarea1/widget/multiplicacion.dart';

class Multiplicacion extends StatefulWidget {
  const Multiplicacion({super.key});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return Body();
  }
}

class Body extends State<Multiplicacion> {
  final TextEditingController multi1 = TextEditingController();
  final TextEditingController multi2 = TextEditingController();

  final _formkey = GlobalKey<FormState>();
  double resul = 0;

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

  void multiplicacion() {
    final m1 = double.tryParse(multi1.text) ?? 0;
    final m2 = double.tryParse(multi2.text) ?? 0;

    setState(() {
      resul = m1 * m2;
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
                controller: multi1,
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
              controller: multi2,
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
            child: ElevatedButton(
              onPressed: (multiplicacion),
              child: Text('X'),
            ),
          ),
          SizedBox(height: 16),
          Text('El resultado es: $resul', style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
