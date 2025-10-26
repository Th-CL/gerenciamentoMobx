class Item {
  const Item( this.nome, this.categoria, this.preco, this.uri );

  final String nome;
  final String categoria;
  final String uri;
  final double preco;

  // Implementando equality para que o Map funcione corretamente
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Item &&
          runtimeType == other.runtimeType &&
          nome == other.nome &&
          categoria == other.categoria &&
          preco == other.preco &&
          uri == other.uri;

  @override
  int get hashCode =>
      nome.hashCode ^
      categoria.hashCode ^
      preco.hashCode ^
      uri.hashCode;
}
