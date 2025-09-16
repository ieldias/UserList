import 'package:flutter/material.dart';

class ListaUsuario extends StatelessWidget {
  // Lista fixa de usuários (sem banco de dados)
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
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Adicionar usuário (não implementado)')),
              );
            },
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
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Editar ${usuarios[index]} (Em construção)')),
                    );
                  },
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
