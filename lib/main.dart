import 'package:flutter/material.dart';

void main() {
  runApp(BarbeariaApp());
}

class BarbeariaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Salão Perukas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.amber,
        textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white)),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.amber,
        ),
      ),
      home: LoginPage(),
    );
  }
}

//
// ================================= LOGIN =================================
//
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final pass = TextEditingController();

  void _login() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ClienteMenu()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Salão Perukas",
                style: TextStyle(
                    color: Colors.amber,
                    fontSize: 32,
                    fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text("Luxo • Estilo • Exclusividade",
                style: TextStyle(color: Colors.white70)),
            SizedBox(height: 40),

            TextField(
              controller: email,
              decoration: InputDecoration(
                labelText: "Email",
                filled: true,
                fillColor: Colors.grey[900],
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),

            SizedBox(height: 12),

            TextField(
              controller: pass,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Senha",
                filled: true,
                fillColor: Colors.grey[900],
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: _login,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                padding: EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Center(child: Text("Entrar")),
            )
          ],
        ),
      ),
    );
  }
}

//
// =========================== TELA PRINCIPAL CLIENTE ===========================
//
class ClienteMenu extends StatelessWidget {
  final List<Map<String, dynamic>> categorias = [
    {"icon": Icons.face, "label": "Barba"},
    {"icon": Icons.spa, "label": "Bem-estar"},
    {"icon": Icons.wb_sunny, "label": "Bronzeamento"},
    {"icon": Icons.cut, "label": "Cabelo"},
    {"icon": Icons.brush, "label": "Estética facial"},
    {"icon": Icons.handshake, "label": "Manicure e\nPedicure"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: Text("Salão Perukas"),
        centerTitle: true,
        elevation: 0,
      ),

      body: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          children: [
            // LOGO CIRCULAR
            Hero(
              tag: "logo",
              child: Container(
                width: 95,
                height: 95,
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: Colors.amber, width: 3),
                ),
                child: Icon(Icons.account_circle,
                    color: Colors.amber, size: 55),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                padding: EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {},
              child: Text("MEUS AGENDAMENTOS"),
            ),

            SizedBox(height: 20),

            Expanded(
              child: GridView.builder(
                itemCount: categorias.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  var item = categorias[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ServicosPage(
                            titulo: item["label"],
                          ),
                        ),
                      );
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeOutBack,
                      decoration: BoxDecoration(
                        color: Color(0xFF0D0D0D),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(item["icon"], color: Colors.amber, size: 45),
                          SizedBox(height: 10),
                          Text(
                            item["label"],
                            style: TextStyle(color: Colors.white, fontSize: 16),
                            textAlign: TextAlign.center,
                          )
                        ],
                      ),
                    ),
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

//
// ================================ SERVIÇOS ================================
//
class ServicosPage extends StatefulWidget {
  final String titulo;

  ServicosPage({required this.titulo});

  @override
  _ServicosPageState createState() => _ServicosPageState();
}

class _ServicosPageState extends State<ServicosPage> {
  List<Map<String, dynamic>> servicos = [
    {"nome": "Corte simples", "preco": 30},
    {"nome": "Barba completa", "preco": 25},
    {"nome": "Corte + Barba", "preco": 50},
    {"nome": "Sombrancelha", "preco": 20},
  ];

  List<Map<String, dynamic>> carrinho = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.titulo)),
      body: ListView.builder(
        itemCount: servicos.length,
        itemBuilder: (_, i) {
          return Card(
            color: Colors.grey[900],
            child: ListTile(
              title: Text(servicos[i]["nome"]),
              subtitle: Text("R\$ ${servicos[i]["preco"]}"),
              trailing: ElevatedButton(
                onPressed: () {
                  setState(() => carrinho.add(servicos[i]));
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BarbeirosPage(
                        servico: servicos[i],
                      ),
                    ),
                  );
                },
                child: Text("Escolher"),
              ),
            ),
          );
        },
      ),
    );
  }
}

//
// =============================== BARBEIROS ===============================
//
class BarbeirosPage extends StatelessWidget {
  final Map servico;

  BarbeirosPage({required this.servico});

  final List<Map<String, dynamic>> barbeiros = [
    {"nome": "João", "nota": 4.9},
    {"nome": "Carlos", "nota": 4.8},
    {"nome": "Rafael", "nota": 4.7},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Escolher Barbeiro")),
      body: ListView.builder(
        itemCount: barbeiros.length,
        itemBuilder: (_, i) {
          return Card(
            color: Colors.grey[900],
            child: ListTile(
              title: Text(barbeiros[i]["nome"]),
              subtitle: Text("Nota: ${barbeiros[i]["nota"]} ⭐"),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CarrinhoPage(
                        servico: servico,
                        barbeiro: barbeiros[i],
                      ),
                    ),
                  );
                },
                child: Text("Selecionar"),
              ),
            ),
          );
        },
      ),
    );
  }
}

//
// =============================== CARRINHO ===============================
//
class CarrinhoPage extends StatelessWidget {
  final Map servico;
  final Map barbeiro;

  CarrinhoPage({required this.servico, required this.barbeiro});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Meu Carrinho")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Serviço:", style: TextStyle(fontSize: 18)),
            Text(servico["nome"], style: TextStyle(fontSize: 22)),
            SizedBox(height: 10),

            Text("Barbeiro:", style: TextStyle(fontSize: 18)),
            Text(barbeiro["nome"], style: TextStyle(fontSize: 22)),
            SizedBox(height: 20),

            Text("Total:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("R\$ ${servico["preco"]}",
                style: TextStyle(fontSize: 28, color: Colors.amber)),

            Spacer(),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(vertical: 18, horizontal: 40),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      backgroundColor: Colors.grey[900],
                      title: Text("Agendado!",
                          style: TextStyle(color: Colors.amber)),
                      content: Text(
                          "${servico["nome"]} com ${barbeiro["nome"]} foi confirmado.",
                          style: TextStyle(color: Colors.white)),
                      actions: [
                        TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text("OK",
                                style: TextStyle(color: Colors.amber)))
                      ],
                    ),
                  );
                },
                child: Text("Confirmar"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
