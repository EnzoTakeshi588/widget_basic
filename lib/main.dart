import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/bio': (context) => const BioSimples(),
        '/colunas': (context) => const TresColunas(),
        '/appbar': (context) => const TelaComAppBar(),
        '/calc': (context) => const CalculadoraSimples(),
        '/tarefas': (context) => const ListaTarefas(),
      },
    );
  }
}

// Tela inicial com os botões de navegação
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Exercícios Flutter")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/bio'),
            child: const Text("1 Bio Simples"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/colunas'),
            child: const Text("2 3 Colunas"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/appbar'),
            child: const Text("3 Tela com AppBar"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/calc'),
            child: const Text("4 Calculadora Simples"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/tarefas'),
            child: const Text("5 Lista de Tarefas"),
          ),
        ],
      ),
    );
  }
}

// 1 Bio Simples
class BioSimples extends StatelessWidget {
  const BioSimples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bio Simples")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage("https://i.pravatar.cc/150"),
            ),
            SizedBox(height: 16),
            Text("João Silva", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("Desenvolvedor Flutter", style: TextStyle(fontSize: 16, color: Colors.grey)),
            SizedBox(height: 12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Apaixonado por tecnologia e desenvolvimento mobile. "
                "Sempre aprendendo coisas novas!",
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }
}

// 2 Colunas Lado a Lado
class TresColunas extends StatelessWidget {
  const TresColunas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("3 Colunas")),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          ColunaItem(icon: Icons.phone, title: "Telefone", desc: "Ligue já"),
          ColunaItem(icon: Icons.email, title: "E-mail", desc: "Envie mensagem"),
          ColunaItem(icon: Icons.map, title: "Localização", desc: "Veja no mapa"),
        ],
      ),
    );
  }
}

class ColunaItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const ColunaItem({super.key, required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 40, color: Colors.blue),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(desc, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

// 3 Tela com AppBar
class TelaComAppBar extends StatelessWidget {
  const TelaComAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            CircleAvatar(
              backgroundImage: NetworkImage("https://i.pravatar.cc/100"),
            ),
            SizedBox(width: 10),
            Text("Maria Souza"),
          ],
        ),
      ),
      body: const Center(child: Text("Conteúdo da Tela")),
    );
  }
}

// 4 Calculadora Simples
class CalculadoraSimples extends StatefulWidget {
  const CalculadoraSimples({super.key});

  @override
  State<CalculadoraSimples> createState() => _CalculadoraSimplesState();
}

class _CalculadoraSimplesState extends State<CalculadoraSimples> {
  final TextEditingController _num1 = TextEditingController();
  final TextEditingController _num2 = TextEditingController();
  String _resultado = "";

  void calcular(String operacao) {
    final double? n1 = double.tryParse(_num1.text);
    final double? n2 = double.tryParse(_num2.text);
    if (n1 == null || n2 == null) {
      setState(() => _resultado = "Entrada inválida");
      return;
    }
    double res = 0;
    switch (operacao) {
      case '+':
        res = n1 + n2;
        break;
      case '-':
        res = n1 - n2;
        break;
      case '×':
        res = n1 * n2;
        break;
      case '÷':
        res = n2 != 0 ? n1 / n2 : double.nan;
        break;
    }
    setState(() => _resultado = "Resultado: $res");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculadora Simples")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: _num1, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Número 1")),
            TextField(controller: _num2, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Número 2")),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(onPressed: () => calcular('+'), child: const Text("+")),
                ElevatedButton(onPressed: () => calcular('-'), child: const Text("-")),
                ElevatedButton(onPressed: () => calcular('×'), child: const Text("×")),
                ElevatedButton(onPressed: () => calcular('÷'), child: const Text("÷")),
              ],
            ),
            const SizedBox(height: 20),
            Text(_resultado, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}

// 5 Lista Interativa de Tarefas
class ListaTarefas extends StatefulWidget {
  const ListaTarefas({super.key});

  @override
  State<ListaTarefas> createState() => _ListaTarefasState();
}

class _ListaTarefasState extends State<ListaTarefas> {
  final List<Map<String, dynamic>> _tarefas = [];
  final TextEditingController _controller = TextEditingController();

  void _adicionarTarefa() {
    if (_controller.text.isEmpty) return;
    setState(() {
      _tarefas.add({"titulo": _controller.text, "feito": false});
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lista de Tarefas")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Nova tarefa",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: _adicionarTarefa,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _tarefas.length,
                itemBuilder: (context, index) {
                  final tarefa = _tarefas[index];
                  return CheckboxListTile(
                    title: Text(
                      tarefa["titulo"],
                      style: TextStyle(
                        decoration: tarefa["feito"] ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    value: tarefa["feito"],
                    onChanged: (val) {
                      setState(() => tarefa["feito"] = val);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
