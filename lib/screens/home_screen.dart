import 'package:flutter/material.dart';
import '../models/usuario.dart';

class HomeScreen extends StatelessWidget {
  final Usuario usuario;

  const HomeScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    final livros = [
      {'titulo': 'Livro 1', 'autor': 'autor 1'},
      {'titulo': 'Livro 2', 'autor': 'autor 2'},
      {'titulo': 'Livro 3', 'autor': 'autor 3'},
      {'titulo': 'Livro 4', 'autor': 'autor 4'},
      {'titulo': 'Livro 5', 'autor': 'autor 5'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Início'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Olá, ${usuario.nome}!',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Últimos livros lidos:',
                style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 16),
            ListView.separated(
              shrinkWrap: true,
              itemCount: livros.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final livro = livros[index];
                return ListTile(
                  leading: const Icon(Icons.book),
                  title: Text(livro['titulo']!),
                  subtitle: Text(livro['autor']!),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}