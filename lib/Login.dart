import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  Login({super.key});

  void _irParaLista(BuildContext context) {
    Navigator.pushNamed(
      context,
      '/lista',
      arguments: 'SSK',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tela de Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Acesso Administrativo',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 28),

              OutlinedButton(
                onPressed: () => _irParaLista(context),
                child: const Text('Lista de usuarios'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
