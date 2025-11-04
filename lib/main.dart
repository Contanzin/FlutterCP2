import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      home: const FormPage(),
    );
  }
}

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final nomeController = TextEditingController();

  final emailController = TextEditingController();

  final senhaController = TextEditingController();

  final confirmacaoSenhaController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool esconderSenha = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cadastro de Usuário")),

      body: Padding(
        padding: const EdgeInsets.all(12.0),

        child: Form(
          key: _formKey,

          child: Column(
            children: [
              _buildNome(),

              _buildEmail(),

              _buildSenha(),

              _buildConfirmacaoSenha(),

              ElevatedButton(
                onPressed: () {
                  final isValid = _formKey.currentState!.validate();
                },

                child: Text("Cadastrar"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNome() {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Informe o nome";
        }

        if (value.length < 6) {
          return "O nome de conter ao menos 6 caracteres";
        }

        return null;
      },

      controller: nomeController,

      decoration: InputDecoration(label: Text("Nome")),
    );
  }

  Widget _buildEmail() {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Informe o email";
        }

        if (!value.contains("@")) {
          return "E-mail inválido";
        }

        return null;
      },

      controller: emailController,

      decoration: InputDecoration(label: Text("Email")),
    );
  }

  Widget _buildSenha() {
    return TextFormField(
      obscureText: esconderSenha,

      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Informe o nome";
        }

        if (value.length < 6) {
          return "O nome de conter ao menos 6 caracteres";
        }

        return null;
      },

      controller: senhaController,

      decoration: InputDecoration(
        label: Text("Senha"),

        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              esconderSenha = !esconderSenha;
            });
          },

          icon: esconderSenha
              ? Icon(Icons.visibility)
              : Icon(Icons.visibility_off),
        ),
      ),
    );
  }

  Widget _buildConfirmacaoSenha() {
    return TextFormField(
      obscureText: true,

      validator: (value) {
        if (value != senhaController.text) {
          return "A confirmação da senha deve ser igual a senha";
        }

        return null;
      },

      controller: confirmacaoSenhaController,

      decoration: InputDecoration(label: Text("ConfirmacaoSenha")),
    );
  }
}
