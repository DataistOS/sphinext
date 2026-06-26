import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/doc_list.dart';
import '../providers/doc_provider.dart';
import 'reader_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sphinext Docs')),
      body: ListView.builder(
        itemCount: docSources.length,
        itemBuilder: (context, index) {
          final doc = docSources[index];
          return ListTile(
            title: Text(doc.name),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Provider.of<DocProvider>(context, listen: false).setDoc(doc);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ReaderScreen()),
              );
            },
          );
        },
      ),
    );
  }
}
