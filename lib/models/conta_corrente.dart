import 'conta.dart';
import 'usuario.dart';

class ContaCorrente extends Conta {
  static const double taxa = 2.5;

  ContaCorrente(super.titular, super.agencia, super.numero, super.saldo);

  @override
  bool sacar(double valor) {
    final total = valor + taxa;
    if (saldo >= total) {
      saldo -= total;
      return true;
    }
    return false;
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'tipo': 'corrente',
      'cpf': titular.cpf,
      'agencia': agencia,
      'numero': numero,
      'saldo': saldo,
      'extrato': extratoToMap(),
    };
  }

  factory ContaCorrente.fromMap(Map<String, dynamic> map, Usuario titular) {
    return ContaCorrente(titular, map['agencia'], map['numero'], map['saldo']);
  }
  @override
  void imprimeDados() {
    print("Tipo: Conta Corrente");
    print("Titular: ${titular.titular}");
    print("CPF: ${titular.cpf}");
    print("Agência: $agencia | Conta: $numero");
    print("Saldo: R\$ $saldo");
  }
}
