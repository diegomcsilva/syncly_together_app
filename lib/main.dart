// Syncly Together - Flutter MVP scaffold
// Arquivos incluídos (exemplos e instruções)

// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'routes.dart';
import 'screens/welcome/welcome_screen.dart';
import 'services/auth_service.dart';
import 'providers/event_provider.dart';
import 'providers/memory_providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Inicializações (ex: Firebase) - comentar/descomentar conforme seu setup
  // await Firebase.initializeApp();

  // Carrega o arquivo .env
  await dotenv.load(fileName: ".env");

  runApp(const SynclyApp());
}

class SynclyApp extends StatelessWidget {
  const SynclyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => EventProvider()),
        ChangeNotifierProvider(create: (_) => MemoryProvider())
        // outros providers: FamilyProvider, EventsProvider, DiaryProvider
      ],
      child: MaterialApp(
        title: 'Syncly Together',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
        ),
        initialRoute: WelcomeScreen.routeName,
        // initialRoute: AgendaFamiliar.routeName,
        // initialRoute: DiaryScreen.routeName,
        // initialRoute: MemoriaDetalhesScreen.routeName,
        routes: appRoutes,
      ),
    );
  }
}


// FIM DO SCAFFOLD

// Observações finais:
// - Este scaffold é um ponto de partida: conecte ao seu backend (Node/NestJS) e implemente endpoints reais.
// - Para Push Notifications, configure Firebase (Android/iOS) e use firebase_messaging + flutter_local_notifications.
// - Armazenamento de fotos: use S3/MinIO via backend ou firebase_storage. No MVP, enviar a foto para backend que salva no object storage.
// - Permissões: implemente roles (admin/editor/viewer) no backend e no app respeitando a UI.

// Próximos passos sugeridos (eu posso gerar/implementar):
// 1) Endpoints de exemplo (login, criar família, listar eventos, criar memória).
// 2) Tela de criação de evento e de memória (com upload de imagem).
// 3) Provider/State management completo para eventos/diário/família.
// 4) Configuração do Firebase para push (arquivos google-services.json / GoogleService-Info.plist).
