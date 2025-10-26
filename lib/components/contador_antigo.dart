import 'package:flutter/material.dart';

// VERSÃO ANTIGA - StatefulWidget com setState
class ContadorAntigo extends StatefulWidget {
  const ContadorAntigo({Key? key}) : super(key: key);

  @override
  State<ContadorAntigo> createState() => _ContadorAntigoState();
}

class _ContadorAntigoState extends State<ContadorAntigo> {
  int valorContador = 0; // Variável local

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            setState(() { // setState antigo
              if (valorContador > 0) {
                valorContador--;
              }
            });
          },
          child: const Icon(Icons.remove_circle_outline, size: 20),
        ),
        Text(
          valorContador.toString(),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            setState(() { // setState antigo
              valorContador++;
            });
          },
          child: const Icon(Icons.add_circle_outline, size: 20),
        ),
      ],
    );
  }
}