import 'package:flutter/material.dart';
import 'package:projeto/Cadastro.dart';
import 'package:projeto/EditarDados.dart';
import 'package:projeto/ListaUsuarios.dart';
import 'package:projeto/Login.dart';

void main() {
  runApp(MaterialApp(
    initialRoute: '/',
    routes: {
      '/': (context) => Login(),
      '/cadastro': (context) => Cadastro(),
      '/editar': (context) => Editar(),
      '/lista': (context) => ListaUsuario(),
    },
  ));
}