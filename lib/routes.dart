// lib/routes.dart

import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
// import 'screens/auth/register_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/family/family_screen.dart';
import 'screens/calendar/calendar_screen.dart';
import 'screens/diary/diary_screen.dart';
import 'screens/welcome/welcome_screen.dart';
import 'screens/agenda/agenda_screen.dart';
import 'screens/diary/memory/memory.dart';
import 'screens/diary/memory/data.dart';
import 'screens/agenda/agenda_event_view_screen.dart';
import 'screens/agenda/agenda_event_create_screen.dart';
import 'screens/agenda/agenda_event_edit_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  SplashScreen.routeName: (context) => const SplashScreen(),
  LoginScreen.routeName: (context) => const LoginScreen(),
  // RegisterScreen.routeName: (context) => const RegisterScreen(),
  HomeScreen.routeName: (context) => const HomeScreen(),
  FamilyScreen.routeName: (context) => const FamilyScreen(),
  CalendarScreen.routeName: (context) => const CalendarScreen(),
  DiaryScreen.routeName: (context) => const DiaryScreen(),
  WelcomeScreen.routeName: (context) => const WelcomeScreen(),
  AgendaFamiliarScreen.routeName: (context) => const AgendaFamiliarScreen(),
  MemoriaDetalhesScreen.routeName: (context) => MemoriaDetalhesScreen(memoria: memoriaSofia),
  AgendaEventViewScreen.routeName: (context) => const AgendaEventViewScreen(),
  AgendaEventCreateScreen.routeName: (context) => const AgendaEventCreateScreen(),
  AgendaEventEditScreen.routeName: (context) => const AgendaEventEditScreen(),
};