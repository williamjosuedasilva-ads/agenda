import 'package:flutter/material.dart';
import 'calendarpage.dart';
import 'main.dart'; // Importação necessária para conseguir voltar à TelaInicioRA

String email = '';
String senha = '';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  bool _senhaOculta = true;

  void _efetuarLogin() {
    if (_formKey.currentState!.validate()) {
      final emailDigitado = _emailController.text;
      final senhaDigitada = _senhaController.text;

      ScaffoldMessenger.of(context).clearSnackBars();

      if (emailDigitado == 'teste@email.com' && senhaDigitada == '123456') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Login realizado com sucesso!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 1),
          ),
        );

        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => const CalendarPage()));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'E-mail ou senha inválidos. Use teste@email.com e 123456',
            ),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 4),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // --- ADICIONADO: BARRA TRANSPARENTE APENAS PARA O BOTÃO VOLTAR ---
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Deixa a barra invisível
        elevation: 0, // Remove qualquer sombra da barra
        leading: IconButton(
          // Ícone de seta azul combinando com a identidade visual do app
          icon: const Icon(Icons.home_rounded, color: Color(0xFF448AFF)),
          onPressed: () {
            // Substitui a tela atual e retorna para o início do RA de forma limpa
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const TelaInicioRA()),
            );
          },
        ),
      ),
      // Estende o corpo para trás da AppBar transparente para não empurrar o layout para baixo
      extendBodyBehindAppBar: true,

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- ELEMENTO 1: ÍCONE SUPERIOR ---
                const Icon(
                  Icons.calendar_month_rounded,
                  size: 80,
                  color: Colors.blueAccent,
                ),
                const SizedBox(height: 10),

                // --- ELEMENTO 2: TEXTO DE BOAS-VINDAS ---
                const Text(
                  'Bem-vindo a Agenda',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 30),

                // --- ELEMENTO 3: CAMPO DE ENTRADA DO E-MAIL ---
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'E-mail',
                    hintText: 'exemplo@email.com',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, insira seu e-mail.';
                    }
                    if (!value.contains('@') || !value.contains('.')) {
                      return 'Insira um e-mail válido.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // --- ELEMENTO 4: CAMPO DE ENTRADA DA SENHA ---
                TextFormField(
                  controller: _senhaController,
                  obscureText: _senhaOculta,
                  decoration: InputDecoration(
                    labelText: 'Senha',
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _senhaOculta ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _senhaOculta = !_senhaOculta;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, insira sua senha.';
                    }
                    if (value.length < 6) {
                      return 'A senha deve conter pelo menos 6 caracteres.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // --- ELEMENTO 5: LINK "ESQUECEU A SENHA?" ---
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Esqueceu a senha?'),
                  ),
                ),
                const SizedBox(height: 20),

                // --- ELEMENTO 6: BOTÃO DE ENTRAR ---
                ElevatedButton(
                  onPressed: _efetuarLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Entrar',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
