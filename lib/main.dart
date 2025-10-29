import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './providers/glacier_provider.dart';
import './screens/glacier_list_screen.dart';

void main() {
  runApp(const GlacierApp());
}

class GlacierApp extends StatelessWidget {
  const GlacierApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GlacierProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Glacier Tracker',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const GlacierListScreen(),
      ),
    );
  }
}