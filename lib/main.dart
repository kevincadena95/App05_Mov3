/* CREA UNA APP QUE DETERMINE LAS RAÍCES DE UNA ECUACION DE SEGUNDO GRADO 
EL USUARIO DEBE INBRESAR a, b y c 
Y EL PROGRAMA DEBE DEVOLVER r * 1 = 2 y r * 2 = 2*/

import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp5());
}

class MiApp5 extends StatelessWidget {
  const MiApp5({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("App 05"),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.keyboard_rounded)),
          ],
        ),
        body: Column(
          children: [
            Text("Ingresa los valores de a, b y c (con a distinto de 0)"),
            inputA(),
            inputB(),
            inputC(),
            ElevatedButton(
              onPressed: () => calcularRaices(context),
              child: Text("Calcular"),
            ),
          ],
        ),
      ),
    );
  }
}

TextEditingController _valorA = TextEditingController();
TextEditingController _valorB = TextEditingController();
TextEditingController _valorC = TextEditingController();

Widget inputA() {
  return (TextField(
    controller: _valorA,
    style: TextStyle(
      fontSize: 20,
      color: const Color.fromARGB(255, 28, 15, 212),
    ),
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      label: Text("Valor A"),
    ),
  ));
}

Widget inputB() {
  return (TextField(
    controller: _valorB,
    style: TextStyle(
      fontSize: 20,
      color: const Color.fromARGB(255, 28, 15, 212),
    ),
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      label: Text("Valor B"),
    ),
  ));
}

Widget inputC() {
  return (TextField(
    controller: _valorC,
    style: TextStyle(
      fontSize: 20,
      color: const Color.fromARGB(255, 28, 15, 212),
    ),
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      label: Text("Valor C"),
    ),
  ));
}

void calcularRaices(BuildContext context) {
  
  double? valorA = double.tryParse(_valorA.text);
  double? valorB = double.tryParse(_valorB.text);
  double? valorC = double.tryParse(_valorC.text);

  double r1;
  double r2;

  String resultado;

  if (valorA == null || valorB == null || valorC == null) {
    resultado = "Ingrese todos los valores correctamente.";
  } else if (valorA == 0) {
    resultado = "El valor de A debe ser distinto de 0.";
  } else {
    double discriminante =
        pow(valorB, 2) - 4 * valorA * valorC;

    if (discriminante < 0) {
      resultado = "La ecuación no tiene raíces reales.";
    } else {
      r1 = (-valorB + sqrt(discriminante)) / (2 * valorA);

      r2 = (-valorB - sqrt(discriminante)) / (2 * valorA);

      resultado = "r1 = $r1 y r2 = $r2";
    }
  }

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Total:"),
        content: Text(resultado),
      );
    },
  );
}