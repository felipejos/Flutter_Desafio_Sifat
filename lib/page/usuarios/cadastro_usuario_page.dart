import 'package:desafio_sifat/helper/crud_usuario_helper.dart';
import 'package:desafio_sifat/model/usuario_model.dart';
import 'package:flutter/material.dart';

class CadastroUsuarioPage extends StatefulWidget {
  final int? id;

  const CadastroUsuarioPage({super.key, this.id});

  @override
  State<CadastroUsuarioPage> createState() => _CadastroUsuarioPageState();
}

class _CadastroUsuarioPageState extends State<CadastroUsuarioPage> {

  final CrudUsuarioHelper crudUsuarioHelper = CrudUsuarioHelper();

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nomeController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _senhaController = TextEditingController();

  @override
  initState() {
    super.initState();
    if (widget.id != null) {
      _carregarUsuario(widget.id!);
    }
  }

  _carregarUsuario(int id) async {
    UsuarioModel? usuario = await crudUsuarioHelper.getUsuario(id);
    if (usuario != null) {
      setState(() {
        _nomeController.text = usuario.nome;
        _emailController.text = usuario.email;
        _senhaController.text = usuario.senha;
      });
    }
  }

  _addUsuario() async {
    String nome = _nomeController.text;
    String email = _emailController.text;
    String senha = _senhaController.text;

    await crudUsuarioHelper.criarUsuario(
      UsuarioModel(nome: nome, email: email, senha: senha),
    );
  }

  _updateUsuario() async {
    String nome = _nomeController.text;
    String email = _emailController.text;
    String senha = _senhaController.text;

    await crudUsuarioHelper.updateUsuario(
      UsuarioModel(id: widget.id, nome: nome, email: email, senha: senha),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text("Cadastro de usuário"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Image.asset("assets/image/logo.png", width: 300),
                  SizedBox(height: 50),

                  TextFormField(
                    controller: _nomeController,
                    style: TextStyle(),
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      label: Text("Nome:"),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),

                  TextFormField(
                    controller: _emailController,
                    style: TextStyle(),
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      label: Text("E-mail"),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _senhaController,
                    style: TextStyle(),
                    keyboardType: TextInputType.text,
                    obscureText: true,
                    decoration: InputDecoration(
                      label: Text("Senha"),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                    ),
                    onPressed: widget.id == null ? _addUsuario : _updateUsuario,
                    child: SizedBox(
                      width: 150,
                      child: Center(
                        child: Text(
                          widget.id == null ? "Criar conta" : "Editar Conta",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
