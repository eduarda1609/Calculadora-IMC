import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora IMC',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final pesoController = TextEditingController();
  final alturaController = TextEditingController();

  String sexoSelecionado = "Masculino";
  String resultado = "";

  void calcularIMC() {

    if (pesoController.text.isEmpty || alturaController.text.isEmpty) {
      setState(() {
        resultado = "Preencha todos os campos!";
      });
      return;
    }

    double peso = double.parse(pesoController.text);
    double altura = double.parse(alturaController.text);

    double imc = peso / (altura * altura);

    String classificacao;

    if (imc < 18.5) {
      classificacao = "Abaixo do peso";
    } else if (imc < 24.9) {
      classificacao = "Peso normal";
    } else if (imc < 29.9) {
      classificacao = "Sobrepeso";
    } else {
      classificacao = "Obesidade";
    }

    setState(() {
      resultado =
          "Sexo: $sexoSelecionado\nIMC: ${imc.toStringAsFixed(2)}\nClassificação: $classificacao";
    });
  }

  void limparCampos() {
    pesoController.clear();
    alturaController.clear();
    setState(() {
      resultado = "";
      sexoSelecionado = "Masculino";
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Calculadora de IMC",
          style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.bold,
          ),
          ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Selecione o sexo:",
              style: TextStyle(fontSize: 20),
            ),

            RadioGroup<String>(
              groupValue: sexoSelecionado,
              onChanged: (value) {
                setState(() {
                  sexoSelecionado = value!;
                });
              },
              child: Column(
                children: const [
                  RadioListTile(
                    title: Text(
                      "Masculino",
                      style: TextStyle(
                        fontSize: 20,
                      )
                      ),
                    value: "Masculino",
                  ),
                  RadioListTile(
                    title: Text(
                      "Feminino",
                      style: TextStyle(
                        fontSize: 20,
                      )
                    ),
                    value: "Feminino",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            TextField(
              controller: pesoController,
              keyboardType: TextInputType.number,
              style: const TextStyle(
                fontSize: 20,
              ),
              decoration: const InputDecoration(
                labelText: "Peso (kg)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: alturaController,
              keyboardType: TextInputType.number,
              style: const TextStyle(
                fontSize: 20,
              ),
              decoration: const InputDecoration(
                labelText: "Altura (m)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                Expanded(
                  child: ElevatedButton(
                    onPressed: calcularIMC,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric ( vertical: 10, horizontal: 40)
                    ),
                    child: const Text(
                      "Calcular",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                      ),
                  ),
                ),

                const SizedBox(width: 40),

                Expanded(
                  child: ElevatedButton(
                    onPressed: limparCampos,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric ( vertical: 10, horizontal: 40)
                    ),
                  
                    child: const Text(
                      "Limpar",
                      style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            Text(
              resultado,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}