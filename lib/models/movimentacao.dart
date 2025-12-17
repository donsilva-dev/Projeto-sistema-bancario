class Movimentacao {
  String tipo; // deposito | saque | transferencia
  double valor;
  DateTime data;
  String? cpfDestino;
  String? cpfOrigem;

  Movimentacao({
    required this.tipo,
    required this.valor,
    required this.data,
    this.cpfDestino,
    this.cpfOrigem,
  });

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {
      'tipo': tipo,
      'valor': valor,
      'data': data.toIso8601String(),
    };

    if (cpfDestino != null) {
      map['cpfDestino'] = cpfDestino;
    }

    if (cpfOrigem != null) {
      map['cpfOrigem'] = cpfOrigem;
    }

    return map;
  }

  factory Movimentacao.fromMap(Map<String, dynamic> map) {
    return Movimentacao(
      tipo: map['tipo'],
      valor: map['valor'],
      data: DateTime.parse(map['data']),
      cpfDestino: map['cpfDestino'],
      cpfOrigem: map['cpfOrigem'],
    );
  }
}
