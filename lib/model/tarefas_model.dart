class TarefasModel{
  final int? id;
  final String titulo;
  final String descricao;
  final DateTime vencimento;
  final bool completo;
  final int usuarioId;
  

  TarefasModel({
    this.id,
    required this.titulo,
    required this.descricao,
    required this.vencimento,
    required this.completo,
    required this.usuarioId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'descricao': descricao,
      'vencimento': vencimento.toIso8601String(),
      'completo': completo ? 1 : 0,
      'usuario_id': usuarioId,
    };
  }

  factory TarefasModel.fromMap(Map<String, dynamic> map) {
    return TarefasModel(
      id: map['id'],
      titulo: map['titulo'],
      descricao: map['descricao'],
      vencimento: DateTime.parse(map['vencimento']),
      completo: map['completo'] == 1, 
      usuarioId: map['usuario_id'],
    );
  }

  
}