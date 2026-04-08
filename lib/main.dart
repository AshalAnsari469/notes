import 'package:flutter/material.dart';
import 'package:notes/notes_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main () async
{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
      url:'https://nliprwrpdvosqhibxsob.supabase.co',
      anonKey:'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5saXByd3JwZHZvc3FoaWJ4c29iIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDkzNjYzMDIsImV4cCI6MjA2NDk0MjMwMn0.9Mmqa-Xxt22KUPs16DRkIjttLVsfRrSZvkGn_ekLHSo');
       runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    home: NotesPage(),
    );
  }
}
