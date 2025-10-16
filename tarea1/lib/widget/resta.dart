import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tarea1/widget/resta.dart';

class Resta extends StatefulWidget {
  const Resta({super.key});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return Body();
  }
}

class Body extends State<Resta> {
  final TextEditingController ress1 = TextEditingController();
  final TextEditingController ress2 = TextEditingController();

  final _formkey = GlobalKey<FormState>();
  double menos = 0;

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

  void restas() {
    final res1 = double.tryParse(ress1.text) ?? 0;
    final res2 = double.tryParse(ress2.text) ?? 0;

    setState(() {
      menos = res1 - res2;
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
                controller: ress1,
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
              controller: ress2,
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
            child: ElevatedButton(onPressed: (restas), child: Text('-')),
          ),
          SizedBox(height: 16),
          Text('El resultado es: $menos', style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
