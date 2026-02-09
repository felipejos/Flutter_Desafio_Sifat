import 'package:desafio_sifat/helper/crud_tarefas_helper.dart';
import 'package:desafio_sifat/model/tarefas_model.dart';
import 'package:desafio_sifat/page/tarefas/cadastro_tarefa_page.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ListarTarefasPage extends StatefulWidget {
  final void Function(TarefasModel tarefa)? onTap;

  final int? usuarioId;

  const ListarTarefasPage({super.key, this.onTap, this.usuarioId});

  @override
  State<ListarTarefasPage> createState() => _ListarTarefasPageState();
}

class _ListarTarefasPageState extends State<ListarTarefasPage> {
  final CrudTarefasHelper crudTarefasHelper = CrudTarefasHelper();

  List<TarefasModel> tarefas = [];

  @override
  void initState() {
    super.initState();
    _carregarTarefas();
  }

  @override
  void didUpdateWidget(covariant ListarTarefasPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    _carregarTarefas();
  }

  String formatDate(DateTime date) {
    DateFormat outputFormat = DateFormat("dd/MM/yyyy", "pt_BR");
    return outputFormat.format(date);
  }

  _carregarTarefas() async {
    List<TarefasModel> lista = await crudTarefasHelper.getAllTarefas(
      widget.usuarioId ?? 0,
    );
    setState(() {
      tarefas.clear();
      tarefas = lista;
    });
  }

  _completarTarefa(int id, bool completo) async {
    await crudTarefasHelper.marcarTarefaCompleta(id, completo);
    _carregarTarefas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context)
              .push(
                MaterialPageRoute<void>(
                  builder: (context) =>
                      CadastroTarefaPage(usuarioId: widget.usuarioId),
                ),
              )
              .then((_) {
                setState(() {
                  _carregarTarefas();
                });
              });
        },
        label: Text("Adicionar Tarefa"),
        icon: Icon(Icons.add),
      ),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Tarefas Listadas"),
      ),
      body: Column(
        children: [
          SizedBox(height: 30),
          Text(
            "Tarefas cadastradas: ${tarefas.length}",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: tarefas.length,
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                  onTap: () {
                    // Ação ao clicar na tarefa, abre uma tela de detalhes ou edita a tarefa
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          actionsAlignment: MainAxisAlignment.spaceAround,
                          title: Center(child: Text(tarefas[index].titulo)),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Descrição: ${tarefas[index].descricao}"),
                              SizedBox(height: 10),
                              Text(
                                "Data de Vencimento: ${tarefas[index].vencimento.toString()}",
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Status: ${tarefas[index].completo ? "Concluída" : "Pendente"}",
                              ),
                            ],
                          ),
                          actions: [
                            Container(
                              width: 100,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.blueAccent,
                              ),
                              child: TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CadastroTarefaPage(
                                        id: tarefas[index].id,
                                        usuarioId: widget.usuarioId,
                                      ),
                                    ),
                                  ).then((_) {
                                    setState(() {
                                      Navigator.of(context).pop();
                                      _carregarTarefas();
                                    });
                                  });
                                },
                                child: Text(
                                  "Editar",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                            Container(
                              width: 100,
                              height: 40,
                              decoration: BoxDecoration(
                                color: tarefas[index].completo
                                    ? Colors.red
                                    : Colors.green,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: TextButton(
                                onPressed: () {
                                  _completarTarefa(
                                    tarefas[index].id ?? 0,
                                    !tarefas[index].completo,
                                  );
                                  Navigator.of(context).pop();
                                },
                                child: Text(
                                  tarefas[index].completo
                                      ? "Pendente"
                                      : "Concluida",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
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
                            SizedBox(
                              width: 130,
                              child: Text(
                                tarefas[index].titulo,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 17,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color: tarefas[index].completo
                                    ? Colors.green
                                    : Colors.red,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  "Status: ${tarefas[index].completo ? "Concluída" : "Pendente"}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Venc. ${formatDate(tarefas[index].vencimento)}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                            SizedBox(height: 10),
                            SizedBox(
                              width: 150,
                              child: Text(
                                tarefas[index].descricao,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 15,
                                ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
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
