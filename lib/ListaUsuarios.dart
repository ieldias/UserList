import 'package:flutter/material.dart';

class ListaUsuario extends StatelessWidget {

  void _irParaEditarTela(BuildContext context) {
    Navigator.pushNamed(
      context,
      '/editar',
      arguments: 'SSK',
    );
  }

  void _irParaSegundaTela(BuildContext context) {
    Navigator.pushNamed(
      context,
      '/cadastro',
      arguments: 'SSK',
    );
  }

  final List<String> usuarios = [
    'Caique',
    'Ielson',
    'Vinicius',
    'Rodrigo',
    'Hugo',
    'Anildo',
  ];

  ListaUsuario({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de usuários'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _irParaSegundaTela(context),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: usuarios.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              child: Text(usuarios[index][0]),
            ),
            title: Text(usuarios[index]),
            subtitle: Text('${usuarios[index].toLowerCase()}@email.com'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _irParaEditarTela(context),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Deletar ${usuarios[index]} (Em construção)')),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
