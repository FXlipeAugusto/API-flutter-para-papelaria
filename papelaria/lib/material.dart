class Produto {
  final String? id; // vem da API (null enquanto ainda não foi cadastrado)
  final String nome;
  final String marca;
  final int estoque;

  const Produto({
    this.id,
    required this.nome,
    required this.marca,
    required this.estoque,
  });

  /// Converte um item do JSON da API em objeto Produto.
  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      id: json['id']?.toString(),
      nome: json['nome']?.toString() ?? '',
      marca: json['marca']?.toString() ?? '',
      estoque: int.tryParse(json['estoque']?.toString() ?? '') ?? 0,
    );
  }

  /// Monta o corpo enviado para a API (cadastrar/atualizar).
  Map<String, dynamic> toJson() => {
    'nome': nome,
    'marca': marca,
    'estoque': estoque,
  };

  @override
  String toString() =>
      'Produto(id: $id, nome: $nome, marca: $marca, estoque: $estoque)';
}
