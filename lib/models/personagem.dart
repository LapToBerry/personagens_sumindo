class Personagem {
  final String? id;
  final String nome;
  final String serie;
  final String localizacao;
  final DateTime dataRegistro;
  final int popularidade;
  final String habilidade;
  final String observacoes;
  final String? foto;

  Personagem({
    this.id,
    required this.nome,
    required this.serie,
    required this.localizacao,
    required this.dataRegistro,
    required this.popularidade,
    required this.habilidade,
    required this.observacoes,
    this.foto,
  });

  factory Personagem.fromMap(Map<String, dynamic> map) {
    return Personagem(
      id: map['id'],
      nome: map['nome'],
      serie: map['serie'],
      localizacao: map['localizacao'],
      dataRegistro: DateTime.parse(map['data_registro']),
      popularidade: map['popularidade'],
      habilidade: map['habilidade'],
      observacoes: map['observacoes'] ?? '',
      foto: map['foto'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'serie': serie,
      'localizacao': localizacao,
      'data_registro': dataRegistro.toIso8601String(),
      'popularidade': popularidade,
      'habilidade': habilidade,
      'observacoes': observacoes,
      'foto': foto,
    };
  }
}