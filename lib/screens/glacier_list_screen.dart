import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/glacier_provider.dart';
import '../widgets/glacier_item.dart';
import 'glacier_form_screen.dart';

class GlacierListScreen extends StatefulWidget {
  const GlacierListScreen({super.key});

  @override
  GlacierListScreenState createState() => GlacierListScreenState();
}

class GlacierListScreenState extends State<GlacierListScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<GlacierProvider>(context, listen: false).loadGlaciers();
  }

  @override
  Widget build(BuildContext context) {
    final glacierProvider = Provider.of<GlacierProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Glacier Tracker')),
      body: glacierProvider.glaciers.isEmpty
          ? const Center(child: Text('No glaciers yet.'))
          : ListView.builder(
              itemCount: glacierProvider.glaciers.length,
              itemBuilder: (ctx, i) =>
                  GlacierItem(glacier: glacierProvider.glaciers[i]),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const GlacierFormScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}