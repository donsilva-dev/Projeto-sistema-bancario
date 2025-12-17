import 'conta.dart';
import 'usuario.dart';

class ContaPoupanca extends Conta {
  ContaPoupanca(super.titular, super.agencia, super.numero, super.saldo);

  @override
  bool sacar(double valor) {
    if (saldo >= valor) {
      saldo -= valor;
      return true;
    }
    return false;
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'tipo': 'poupanca',
      'cpf': titular.cpf,
      'agencia': agencia,
      'numero': numero,
      'saldo': saldo,
      'extrato': extratoToMap(),
    };
  }

  factory ContaPoupanca.fromMap(Map<String, dynamic> map, Usuario titular) {
    return ContaPoupanca(titular, map['agencia'], map['numero'], map['saldo']);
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
