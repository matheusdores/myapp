class ItemDTO {
  final int id;
  final String descricao;
  final DateTime dataCriacao;
  final DateTime dataLimite;
  final int usuarioId;

  ItemDTO({
    required this.id,
    required this.descricao,
    required this.dataCriacao,
    required this.dataLimite,
    required this.usuarioId,
  });

  /// Cria um objeto a partir de JSON (Map)
  factory ItemDTO.fromJson(Map<String, dynamic> json) {
    return ItemDTO(
      id: json['id'],
      descricao: json['descricao'],
      dataCriacao: DateTime.parse(json['dataCriacao']),
      dataLimite: DateTime.parse(json['dataLimite']),
      usuarioId: json['usuarioId'],
    );
  }

  /// Converte o objeto em JSON (Map)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'descricao': descricao,
      'dataCriacao': dataCriacao.toIso8601String(),
      'dataLimite': dataLimite.toIso8601String(),
      'usuarioId': usuarioId,
    };
  }
}
