import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  Login({super.key});

  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();

  void _login(BuildContext context) {
    final email = _emailController.text;
    final senha = _senhaController.text;
    print('Email: $email');
    print('Senha: $senha');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tentando Fazer Login')),
    );
  }

  void _irParaSegundaTela(BuildContext context) {
    Navigator.pushNamed(
      context,
      '/cadastro',
      arguments: 'SSK',
    );
  }

  void _irParaEditarTela(BuildContext context) {
    Navigator.pushNamed(
      context,
      '/editar',
      arguments: 'SSK',
    );
  }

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
              const SizedBox(height: 48),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'Digite seu email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 28),
              TextFormField(
                controller: _senhaController,
                decoration: const InputDecoration(
                  labelText: 'Senha',
                  hintText: 'Digite sua senha',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),

                ),

                obscureText: true,
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () => _login(context),
                child: const Text('Entrar'),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => _irParaSegundaTela(context),
                child: const Text('Cadastrar'),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => _irParaEditarTela(context),
                child: const Text('Atualizar Cadastro'),
              ),
              const SizedBox(height: 16),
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
