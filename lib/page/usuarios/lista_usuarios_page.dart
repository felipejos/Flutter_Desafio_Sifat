import 'package:desafio_sifat/helper/crud_usuario_helper.dart';
import 'package:desafio_sifat/model/usuario_model.dart';
import 'package:desafio_sifat/page/usuarios/cadastro_usuario_page.dart';
import 'package:flutter/material.dart';

class ListaUsuariosPage extends StatefulWidget {
  const ListaUsuariosPage({super.key});

  @override
  State<ListaUsuariosPage> createState() => _ListaUsuariosPageState();
}

class _ListaUsuariosPageState extends State<ListaUsuariosPage> {
  final CrudUsuarioHelper crudUsuarioHelper = CrudUsuarioHelper();

  List<UsuarioModel> usuarios = [];

  @override
  void initState() {
    super.initState();
    _carregarUsuarios();
  }

  _carregarUsuarios() async {
    List<UsuarioModel> lista = await crudUsuarioHelper.getAllUsuarios();
    setState(() {
      usuarios = lista;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Lista de usuários"),
      ),
      body: Column(
        children: [
          SizedBox(height: 30),
          Text(
            "Usuarios cadastrados: ${usuarios.length}",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: usuarios.length,
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                  onTap: () {},
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.blueAccent,
                    ),
                    height: 80,
                    margin: const EdgeInsets.all(3),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              usuarios[index].nome,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 17,
                              ),
                            ),
                            Text(
                              "E-mail ${usuarios[index].email}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        FloatingActionButton.small(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CadastroUsuarioPage(
                                  id: usuarios[index].id,
                                ),
                              ),
                            );
                          },
                          backgroundColor: Colors.orange,
                          child: Icon(Icons.edit, color: Colors.white),
                        ),
                        FloatingActionButton.small(
                          backgroundColor: Colors.red,
                          child: Icon(
                            Icons.delete,
                            color: Colors.white,
                          ),
                          onPressed: () async {
                            await crudUsuarioHelper.deleteUsuario(
                              usuarios[index].id!,
                            );
                            _carregarUsuarios();
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
