import 'dart:convert';
import 'dart:io';
import 'package:bank/models/usuario.dart';

class UsuarioService {
  final String _path = 'data/usuarios.json';
  List<Usuario> usuarios = [];

  UsuarioService() {
    _carregarUsuarios();
  }

  // ===============================
  // CARREGAR USUÁRIOS DO JSON
  // ===============================
  void _carregarUsuarios() {
    final file = File(_path);

    if (!file.existsSync()) {
      file.createSync(recursive: true);
      file.writeAsStringSync(jsonEncode([]));
    }

    final conteudo = file.readAsStringSync();
    final List<dynamic> lista = jsonDecode(conteudo);

    usuarios = lista.map((e) => Usuario.fromMap(e)).toList();
  }

  // ===============================
  // SALVAR USUÁRIOS NO JSON
  // ===============================
  void _salvarUsuarios() {
    final file = File(_path);
    final json = jsonEncode(usuarios.map((u) => u.toMap()).toList());
    file.writeAsStringSync(json);
  }

  // ===============================
  // BUSCAR USUÁRIO POR CPF
  // ===============================
  Usuario? buscarPorCpf(String cpf) {
    for (var u in usuarios) {
      if (u.cpf == cpf) {
        return u;
      }
    }
    return null;
  }

  // ===============================
  // CADASTRAR USUÁRIO
  // ===============================
  bool cadastrarUsuario(String nome, String cpf) {
    if (buscarPorCpf(cpf) != null) {
      return false; // CPF já existe
    }

    usuarios.add(Usuario(nome, cpf));
    _salvarUsuarios();
    return true;
  }
}
