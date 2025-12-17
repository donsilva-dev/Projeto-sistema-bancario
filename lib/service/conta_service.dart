import 'dart:convert';
import 'dart:io';

import 'package:bank/models/conta.dart';
import 'package:bank/models/conta_corrente.dart';
import 'package:bank/models/conta_poupaca.dart';
import 'package:bank/models/usuario.dart';

import 'usuario_service.dart';

class ContaService {
  final String _path = 'data/contas.json';
  List<Conta> contas = [];

  final UsuarioService usuarioService;

  ContaService(this.usuarioService) {
    _carregarContas();
  }

  // ===============================
  // CARREGAR CONTAS
  // ===============================
  void _carregarContas() {
    final file = File(_path);

    if (!file.existsSync()) {
      file.createSync(recursive: true);
      file.writeAsStringSync(jsonEncode([]));
    }

    final conteudo = file.readAsStringSync();
    final List<dynamic> lista = jsonDecode(conteudo);

    contas = lista.map((map) {
      final usuario = usuarioService.buscarPorCpf(map['cpf']) as Usuario;

      return Conta.fromMap(map, usuario);
    }).toList();
  }

  // ===============================
  // SALVAR CONTAS
  // ===============================
  void _salvarContas() {
    final file = File(_path);
    final json = jsonEncode(contas.map((c) => c.toMap()).toList());
    file.writeAsStringSync(json);
  }

  void salvar() {
    _salvarContas();
  }

  // ===============================
  // BUSCAR CONTA POR CPF
  // ===============================
  Conta? buscarContaPorCpf(String cpf) {
    for (var c in contas) {
      if (c.titular.cpf == cpf) {
        return c;
      }
    }
    return null;
  }

  // ===============================
  // CRIAR CONTA
  // ===============================
  bool criarConta({required String cpf, required String tipo}) {
    final usuario = usuarioService.buscarPorCpf(cpf);

    if (usuario == null) return false;
    if (buscarContaPorCpf(cpf) != null) return false;

    Conta conta;

    if (tipo == '1') {
      conta = ContaCorrente(usuario, '0001', '${contas.length + 1}', 50);
    } else {
      conta = ContaPoupanca(usuario, '0002', '${contas.length + 1}', 30);
    }

    contas.add(conta);
    _salvarContas();
    return true;
  }
}
