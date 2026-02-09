import 'package:desafio_sifat/helper/crud_tarefas_helper.dart';
import 'package:desafio_sifat/model/tarefas_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CadastroTarefaPage extends StatefulWidget {
  final int? usuarioId;
  final int? id;
  const CadastroTarefaPage({super.key, this.usuarioId, this.id});

  @override
  State<CadastroTarefaPage> createState() => _CadastroTarefaPageState();
}

class _CadastroTarefaPageState extends State<CadastroTarefaPage> {
  final CrudTarefasHelper crudTarefasHelper = CrudTarefasHelper();

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _tituloController = TextEditingController();

  final TextEditingController _descricaoController = TextEditingController();

  final TextEditingController _vencimentoController = TextEditingController();

  @override
  initState() {
    super.initState();
    if (widget.id != null) {
      _buscarTarefaId();
    }
  }

  DateFormat _dateFormat = DateFormat("dd/MM/yyyy");

  _addTarefa() async {
    String titulo = _tituloController.text;
    String descricao = _descricaoController.text;
    String vencimento = _vencimentoController.text;
    int usuarioId = widget.usuarioId ?? 0;
    DateTime selectedDate = _dateFormat.parse(vencimento, true);
    await crudTarefasHelper.criarTarefa(
      TarefasModel(
        titulo: titulo,
        descricao: descricao,
        vencimento: selectedDate,
        completo: false,
        usuarioId: usuarioId,
      ),
    );
  }

  _buscarTarefaId() async {
    if (widget.id != null) {
      TarefasModel? tarefa = await crudTarefasHelper.getTarefaId(widget.id!);
      if (tarefa != null) {
        _tituloController.text = tarefa.titulo;
        _descricaoController.text = tarefa.descricao;
        _vencimentoController.text = _dateFormat.format(tarefa.vencimento);
      }
    }
  }

  _atualizarTarefa() async {
    String titulo = _tituloController.text;
    String descricao = _descricaoController.text;
    String vencimento = _vencimentoController.text;
    DateTime selectedDate = _dateFormat.parse(vencimento, true);
    int usuarioId = widget.usuarioId ?? 0;

    if (widget.id != null) {
      await crudTarefasHelper.updateTarefa(
        TarefasModel(
          id: widget.id,
          titulo: titulo,
          descricao: descricao,
          vencimento: selectedDate,
          completo: false,
          usuarioId: usuarioId,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text("Cadastro de tarefa"),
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
                    controller: _tituloController,
                    style: TextStyle(),
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      label: Text("Titulo:"),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _vencimentoController,
                    style: TextStyle(),
                    keyboardType: TextInputType.datetime,
                    decoration: InputDecoration(
                      hintText: "dd/mm/yyyy",
                      label: Text("Data de vencimento:"),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _descricaoController,
                    minLines: 3,
                    maxLines: 5,
                    style: TextStyle(),
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      label: Text("Descrição:"),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                    ),
                    onPressed: () {
                      widget.id == null ? _addTarefa() : _atualizarTarefa();
                      Navigator.pop(context);
                    },
                    child: SizedBox(
                      width: 150,
                      child: Center(
                        child: Text(
                          widget.id == null ? "Criar" : "Atualizar",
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
