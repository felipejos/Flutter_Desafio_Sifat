import 'package:desafio_sifat/helper/crud_usuario_helper.dart';
import 'package:desafio_sifat/model/usuario_model.dart';
import 'package:desafio_sifat/page/tarefas/listar_tarefas_page.dart';
import 'package:desafio_sifat/page/usuarios/cadastro_usuario_page.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final CrudUsuarioHelper crudUsuarioHelper = CrudUsuarioHelper();

  final _formkey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _senhaController = TextEditingController();
  int? usuarioId;

  bool logado = false;

  _login() async {
    String email = _emailController.text;
    String senha = _senhaController.text;

    UsuarioModel? usuario = await crudUsuarioHelper.getUsuarioByEmail(
      email,
      senha,
    );

    if (usuario?.email == email && usuario?.senha == senha) {
      usuarioId = usuario?.id;

      setState(() {
        logado = true;
      });
    }
  }

  final Uri emailLaunchUri = Uri(
    scheme: 'mailto',
    path: 'felipejossoares92@gmail.com',
    queryParameters: {'subject': 'Assunto', 'body': 'Corpo do e-mail'},
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text("Login"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Form(
              key: _formkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Image.asset("assets/image/logo.png", width: 300),
                  SizedBox(height: 30),
                  Text(
                    "Sua rotina em modo turbo com: o app de tarefas definitivo!",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 50),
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
                    onPressed: () {
                      _login().then((_) {
                        if (logado) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ListarTarefasPage(usuarioId: usuarioId),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("E-mail ou senha incorretos"),
                            ),
                          );
                        }
                      });
                    },
                    child: SizedBox(
                      width: 150,
                      child: Center(
                        child: Text(
                          "Entrar",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CadastroUsuarioPage(),
                            ),
                          );
                        },
                        child: Text("Criar conta"),
                      ),
                      SizedBox(width: 30),
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                actionsAlignment: MainAxisAlignment.spaceAround,
                                title: Center(
                                  child: TextFormField(
                                    controller: _emailController,
                                    style: TextStyle(),
                                    keyboardType: TextInputType.text,
                                    decoration: InputDecoration(
                                      label: Text("E-mail"),
                                      border: OutlineInputBorder(),
                                    ),
                                  ),
                                ),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [],
                                ),
                                actions: [
                                  ElevatedButton(
                                    onPressed: () async {
                                      if (await canLaunchUrl(emailLaunchUri)) {
                                        await launchUrl(emailLaunchUri);
                                      }
                                    },
                                    child: Text("Enviar"),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: Text("Esqueci minha senha"),
                      ),
                    ],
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
