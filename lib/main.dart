import 'package:flutter/material.dart';
import 'login.dart'; // Importação da sua tela de login

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minha Agenda',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TelaInicioRA(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TelaInicioRA extends StatelessWidget {
  const TelaInicioRA({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos a cor azul no ícone e no botão
    const corAzulApp = Color(0xFF448AFF); // Tom de azul accent vibrante

    return Scaffold(
      backgroundColor: const Color(
        0xFFF5F5F5,
      ), // Fundo cinza bem clarinho que ocupa a tela toda
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // --- NOVO ELEMENTO: ÍCONE DE CALENDÁRIO ---
              const Icon(
                Icons
                    .calendar_month_rounded, // Desenho de folhinha de calendário
                size: 100, // Tamanho destacado igual ao da imagem
                color: corAzulApp,
              ),
              const SizedBox(height: 40),

              const Text(
                'Bem Vindo,\nWilliam!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Color(
                    0xFF3F51B5,
                  ), // Azul/Roxo intermediário para o texto
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'MEU RA: 1202991-1',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const Spacer(flex: 3),

              // --- BOTÃO ENTRAR ATUALIZADO (AZUL E ARREDONDADO) ---
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: corAzulApp, // Cor azul ajustada com a imagem
                  foregroundColor: Colors.white, // Texto interno branco
                  minimumSize: const Size(
                    double.infinity,
                    54,
                  ), // Botão largo ocupando as laterais
                  elevation: 0, // Visual flat/limpo sem sombra pesada
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      12,
                    ), // Bordas levemente arredondadas do novo botão
                  ),
                ),
                child: const Text(
                  'Entrar',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
