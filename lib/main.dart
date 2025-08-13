import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: HomePage()));

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Formulario> formularios = [
    Formulario(),
    Formulario(),
    Formulario(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: formularios.map((form) {
            return Container(
              width: 300,
              margin: EdgeInsets.all(8),
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Nome completo:"),
                  SizedBox(height: 8),
                  TextField(
                    controller: form.nomeController,
                  ),
                  SizedBox(height: 12),
                  Text("Data de nascimento:"),
                  SizedBox(height: 8),
                  TextButton(
                    onPressed: () async {
                      DateTime? dataEscolhida = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      );
                      if (dataEscolhida != null) {
                        setState(() {
                          form.dataNascimento = dataEscolhida;
                        });
                      }
                    },
                    child: Text(
                      form.dataNascimento == null
                          ? "Selecionar data"
                          : "${form.dataNascimento!.day}/${form.dataNascimento!.month}/${form.dataNascimento!.year}",
                    ),
                  ),
                  SizedBox(height: 12),
                  Text("Sexo:"),
                  SizedBox(height: 8),
                  DropdownButton<String>(
                    value: form.generoSelecionado,
                    items: [
                      DropdownMenuItem(
                          value: "Homem", child: Text("Homem")),
                      DropdownMenuItem(
                          value: "Mulher", child: Text("Mulher")),
                    ],
                    onChanged: (String? novoValor) {
                      setState(() {
                        form.generoSelecionado = novoValor!;
                      });
                    },
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class Formulario {
  TextEditingController nomeController = TextEditingController();
  DateTime? dataNascimento;
  String generoSelecionado = "Homem";
}
