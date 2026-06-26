import 'package:flutter/material.dart';

void main() {
  runApp(const StudioAdminApp());
}

class StudioAdminApp extends StatelessWidget {
  const StudioAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jéssica Luana Nail Design - Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFDFBF7), // Tom terroso bem claro/clean
        primaryColor: const Color(0xFFC5A880), // Dourado elegante
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8C6239), // Terroso base
          primary: const Color(0xFFC5A880),
          secondary: const Color(0xFF8C6239),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(color: Color(0xFF4A3B32), fontWeight: FontWeight.bold, fontFamily: 'serif'),
          bodyLarge: TextStyle(color: Color(0xFF4A3B32)),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// --- TELA DE LOGIN ---
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _login() {
    if (_formKey.currentState!.validate()) {
      // Validação simulando administrador único
      if (_userController.text == 'admin' && _passwordController.text == '1234') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Usuário ou senha incorretos!'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF5EBE6), Color(0xFFFDFBF7)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Espaço para a Logo ou Nome com Estilo
                    const Icon(Icons.brush_outlined, size: 60, color: Color(0xFFC5A880)),
                    const SizedBox(height: 16),
                    Text(
                      'Jéssica Luana',
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: Center(textAlign: TextAlign.center),
                    ),
                    const Text(
                      'NAIL DESIGN - ADMIN',
                      style: TextStyle(letterSpacing: 2, fontSize: 12, color: Color(0xFF8C6239), fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 48),
                    
                    // Campo Usuário
                    TextFormField(
                      controller: _userController,
                      decoration: InputDecoration(
                        labelText: 'Usuário Administrador',
                        labelStyle: const TextStyle(color: Color(0xFF8C6239)),
                        prefixIcon: const Icon(Icons.person_outline, color: Color(0xFFC5A880)),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFFC5A880), width: 2),
                        ),
                      ),
                      validator: (value) => value!.isEmpty ? 'Insira o usuário' : null,
                    ),
                    const SizedBox(height: 16),
                    
                    // Campo Senha
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Senha',
                        labelStyle: const TextStyle(color: Color(0xFF8C6239)),
                        prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFFC5A880)),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFFC5A880), width: 2),
                        ),
                      ),
                      validator: (value) => value!.isEmpty ? 'Insira a senha' : null,
                    ),
                    const SizedBox(height: 32),
                    
                    // Botão Entrar
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8C6239),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 2,
                        ),
                        child: const Text('ENTRAR', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// --- CONTAINER DO DASHBOARD (ABAS) ---
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const SendPointsTab(),
    const HistoryTab(),
    const ServicesTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jéssica Luana Admin', style: TextStyle(color: Color(0xFF4A3B32), fontWeight: FontWeight.w600, fontSize: 18)),
        backgroundColor: const Color(0xFFF5EBE6),
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Color(0xFF8C6239)),
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
            },
          )
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFF8C6239),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Pontuar'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Histórico'),
          BottomNavigationBarItem(icon: Icon(Icons.star_outline), label: 'Serviços'),
        ],
      ),
    );
  }
}

// --- ABA 1: ENVIAR PONTOS ---
class SendPointsTab extends StatefulWidget {
  const SendPointsTab({super.key});

  @override
  State<SendPointsTab> createState() => _SendPointsTabState();
}

class _SendPointsTabState extends State<SendPointsTab> {
  final _phoneController = TextEditingController();
  final _pointsController = TextEditingController();

  void _sendPoints() {
    String phone = _phoneController.text;
    String points = _pointsController.text;

    if (phone.isNotEmpty && points.isNotEmpty) {
      // Exemplo de sucesso como solicitado (Simulando busca do Firebase)
      String clientName = "Maria Silva"; 
      
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Text('Sucesso!', style: TextStyle(color: Color(0xFF4A3B32))),
            ],
          ),
          content: Text('Pontos enviados para $clientName\nNúmero: $phone\nQuantidade: $points pts'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _phoneController.clear();
                _pointsController.clear();
              },
              child: const Text('OK', style: TextStyle(color: Color(0xFF8C6239))),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Enviar Pontuação', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF4A3B32))),
          const SizedBox(height: 8),
          const Text('Digite os dados do cliente para creditar os pontos.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: 'Número do Cliente (WhatsApp)',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _pointsController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Quantidade de Pontos',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _sendPoints,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC5A880), // Dourado
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('ENVIAR PONTOS', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }
}

// --- ABA 2: HISTÓRICO DE ENVIOS ---
class HistoryTab extends StatelessWidget {
  const HistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Dados estáticos para simulação visual
    final List<Map<String, dynamic>> historyMock = [
      {'name': 'Maria Silva', 'phone': '(71) 99999-0001', 'points': '+40 pts', 'date': 'Hoje, 14:30'},
      {'name': 'Ana Souza', 'phone': '(71) 99999-0002', 'points': '+20 pts', 'date': 'Ontem, 11:15'},
      {'name': 'Beatriz Santos', 'phone': '(71) 99999-0003', 'points': '+40 pts', 'date': '24 Jun, 17:00'},
    ];

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Histórico de Envios', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF4A3B32))),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: historyMock.length,
              itemBuilder: (context, index) {
                final item = historyMock[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFF5EBE6),
                      child: Icon(Icons.arrow_upward, color: Colors.green),
                    ),
                    title: Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${item['phone']}\n${item['date']}'),
                    isThreeLine: true,
                    trailing: Text(
                      item['points'],
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 16),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --- ABA 3: SERVIÇOS E CONFIGURAÇÃO ---
class ServicesTab extends StatelessWidget {
  const ServicesTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Dados estáticos para simulação visual dos serviços configurados
    final List<Map<String, dynamic>> servicesMock = [
      {'service': 'Aplicação em Gel', 'points': '40 pontos'},
      {'service': 'Manicure Simples', 'points': '20 pontos'},
      {'service': 'Manutenção de Fibra', 'points': '35 pontos'},
    ];

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Serviços & Pontuações', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF4A3B32))),
          const SizedBox(height: 8),
          const Text('Aqui você gerencia o que vai aparecer no app do cliente.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: servicesMock.length,
              itemBuilder: (context, index) {
                final item = servicesMock[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFF5EBE6))),
                  child: ListTile(
                    title: Text(item['service'], style: const TextStyle(fontWeight: FontWeight.w600)),
                    trailing: Chip(
                      label: Text(item['points']),
                      backgroundColor: const Color(0xFFF5EBE6),
                      labelStyle: const TextStyle(color: Color(0xFF8C6239), fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () {
                // Futura ação para enviar novos parâmetros ao Firebase
              },
              icon: const Icon(Icons.add),
              label: const Text('ADICIONAR NOVO SERVIÇO'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8C6239),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
