import 'package:elo_solidario/src/features/auth/presentation/routes.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Importa o arquivo de rotas que configuramos

void main() async {
  // 1. Garante a inicialização dos bindings do Flutter
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // 2. Inicializa o Firebase (ele usará o seu google-services.json)
    await Firebase.initializeApp();
    print("🚀 Firebase conectado com sucesso!");
  } catch (e) {
    print("❌ Erro ao conectar no Firebase: $e");
  }

  runApp(
    // 3. ProviderScope é necessário para o Riverpod funcionar
    const ProviderScope(child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Elo Solidário',
      debugShowCheckedModeBanner: false,

      // 4. Configuração do Tema Global (Cores e Estilos)
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1A73E8), // Azul padrão do projeto
        // Estilização global dos campos de texto (TextField)
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey[50],
        ),
      ),

      // 5. Conecta o MaterialApp ao nosso arquivo de rotas
      routerConfig: router,
    );
  }
}
