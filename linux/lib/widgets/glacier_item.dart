import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/glacier.dart';
import '../providers/glacier_provider.dart';
import '../screens/glacier_form_screen.dart';

class GlacierItem extends StatelessWidget {
  final Glacier glacier;
  const GlacierItem({super.key, required this.glacier});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<GlacierProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: ListTile(
        title: Text(glacier.name),
        subtitle: Text('Location: ${glacier.location}\nHeight: ${glacier.height} m'),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => GlacierFormScreen(glacier: glacier),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => provider.deleteGlacier(glacier.id!),
            ),
          ],
        ),
      ),
    );
  }
}