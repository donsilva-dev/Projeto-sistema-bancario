import 'package:bank/models/conta_corrente.dart';
import 'package:bank/models/conta_poupaca.dart';
import 'package:bank/models/movimentacao.dart';
import 'package:bank/models/usuario.dart';

abstract class Conta {
  Usuario titular;
  String agencia;
  String numero;
  double saldo;
  List<Movimentacao> extrato = [];

  Conta(this.titular, this.agencia, this.numero, this.saldo);

  // ===============================
  // REGISTRO
  // ===============================
  void registrar(Movimentacao m) {
    extrato.add(m);
  }

  List<Map<String, dynamic>> extratoToMap() =>
      extrato.map((e) => e.toMap()).toList();

  // ===============================
  // OPERAÇÕES
  // ===============================
  void depositar(double valor) {
    if (valor <= 0) return;

    saldo += valor;

    registrar(
      Movimentacao(tipo: 'deposito', valor: valor, data: DateTime.now()),
    );
  }

  bool sacar(double valor) {
    if (valor <= 0 || saldo < valor) return false;

    saldo -= valor;

    registrar(Movimentacao(tipo: 'saque', valor: valor, data: DateTime.now()));

    return true;
  }

  bool transferir(double valor, Conta destino) {
    if (valor <= 0) return false;
    if (saldo < valor) return false;
    if (numero == destino.numero) return false;

    // debita origem
    saldo -= valor;

    registrar(
      Movimentacao(
        tipo: 'transferencia',
        valor: valor,
        data: DateTime.now(),
        cpfDestino: destino.titular.cpf,
      ),
    );

    // credita destino
    destino.saldo += valor;

    destino.registrar(
      Movimentacao(
        tipo: 'deposito',
        valor: valor,
        data: DateTime.now(),
        cpfOrigem: titular.cpf,
      ),
    );

    return true;
  }

  // ===============================
  // INTERFACE
  // ===============================
  void imprimeDados();

  // ===============================
  // JSON
  // ===============================
  Map<String, dynamic> toMap();

  static Conta fromMap(Map<String, dynamic> map, Usuario titular) {
    Conta conta;

    if (map['tipo'] == 'corrente') {
      conta = ContaCorrente.fromMap(map, titular);
    } else {
      conta = ContaPoupanca.fromMap(map, titular);
    }

    if (map['extrato'] != null) {
      conta.extrato = (map['extrato'] as List)
          .map((e) => Movimentacao.fromMap(e))
          .toList();
    }

    return conta;
  }
}
