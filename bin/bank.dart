import 'dart:io';
import 'package:bank/service/conta_service.dart';
import 'package:bank/service/usuario_service.dart';

void main() {
  final usuarioService = UsuarioService();
  final contaService = ContaService(usuarioService);

  while (true) {
    print("\n==== SISTEMA BANCÁRIO ====");
    print("1 - Cadastrar usuário");
    print("2 - Criar conta");
    print("3 - Listar contas");
    print("4 - Depositar");
    print("5 - Sacar");
    print("6 - Transferência");
    print("7 - Extrato");

    print("0 - Sair");

    stdout.write("> ");
    final opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        cadastrarUsuario(usuarioService);
        break;

      case '2':
        criarConta(usuarioService, contaService);
        break;

      case '3':
        listarContas(contaService);
        break;
      case '4':
        depositar(contaService);
        break;

      case '5':
        sacar(contaService);
        break;
      case '6':
        transferir(contaService);
        break;
      case '7':
        extrato(contaService);
        break;

      case '0':
        print("\n>Encerrando sistema...");
        return;

      default:
        print("Opção inválida!");
    }
  }
}

void pause() {
  print('\nPressione Enter para voltar ao menu...');
  stdin.readLineSync();
}

void clearScreen() {
  // Limpa a tela usando ANSI escape codes
  stdout.write('\x1B[2J\x1B[0;0H');
}

void depositar(ContaService contaService) {
  clearScreen();
  stdout.write("CPF do titular: ");
  final cpf = stdin.readLineSync()!;

  final conta = contaService.buscarContaPorCpf(cpf);

  if (conta == null) {
    stdout.writeln();
    print("> Conta não encontrada.");
    pause();
    return;
  }
  stdout.writeln();
  stdout.write("Valor para depósito: ");
  final valor = double.parse(stdin.readLineSync()!);

  conta.depositar(valor);
  contaService.salvar();

  print("\nDepósito realizado com sucesso!");
  print("\nSaldo atual: R\$ ${conta.saldo}");
  pause();
  clearScreen();
}

void sacar(ContaService contaService) {
  clearScreen();
  stdout.write("CPF do titular: ");
  final cpf = stdin.readLineSync()!;

  final conta = contaService.buscarContaPorCpf(cpf);

  if (conta == null) {
    print("Conta não encontrada.");
    pause();
    clearScreen();
    return;
  }
  stdout.write("\nValor para saque: ");
  final valor = double.parse(stdin.readLineSync()!);

  final sucesso = conta.sacar(valor);

  if (!sucesso) {
    print("> Saldo insuficiente ou valor inválido.");
    pause();
    clearScreen();
    return;
  }

  contaService.salvar();

  print("\nSaque realizado com sucesso!");
  print("\nSaldo atual: R\$ ${conta.saldo}");
  pause();
  clearScreen();
}

void extrato(ContaService contaService) {
  clearScreen();
  stdout.write("CPF: ");
  final cpf = stdin.readLineSync()!;

  final conta = contaService.buscarContaPorCpf(cpf);

  if (conta == null) {
    stdout.writeln();
    print("> Conta não encontrada.");
    pause();
    clearScreen();
    return;
  }

  if (conta.extrato.isEmpty) {
    stdout.writeln();
    print("> Nenhuma movimentação.");
    pause();
    clearScreen();
    return;
  }

  print("\n=== EXTRATO ===");
  for (var m in conta.extrato) {
    print(
      "${m.data} | ${m.tipo.toUpperCase()} | R\$ ${m.valor}"
      "${m.cpfDestino != null ? ' -> ${m.cpfDestino}' : ''}",
    );
  }
  pause();
  clearScreen();
}

void transferir(ContaService contaService) {
  clearScreen();
  stdout.write("CPF da conta origem: ");
  final cpfOrigem = stdin.readLineSync()!;

  final contaOrigem = contaService.buscarContaPorCpf(cpfOrigem);
  if (contaOrigem == null) {
    print("> Conta de origem não encontrada.");
    pause();
    clearScreen();
    return;
  }

  stdout.write("CPF da conta destino: ");
  final cpfDestino = stdin.readLineSync()!;

  final contaDestino = contaService.buscarContaPorCpf(cpfDestino);
  if (contaDestino == null) {
    stdout.writeln();
    print("> Conta de destino não encontrada.");
    pause();
    clearScreen();
    return;
  }

  stdout.writeln();
  stdout.write("> Valor da transferência: ");
  final valor = double.parse(stdin.readLineSync()!);

  final sucesso = contaOrigem.transferir(valor, contaDestino);

  if (!sucesso) {
    stdout.writeln();
    print("> Transferência não realizada.");
    pause();
    clearScreen();
    return;
  }

  contaService.salvar();
  stdout.writeln();
  print("> Transferência realizada com sucesso!");
  pause();
  clearScreen();
}

void cadastrarUsuario(UsuarioService service) {
  clearScreen();
  stdout.write("Nome: ");
  final nome = stdin.readLineSync()!;

  stdout.write("CPF: ");
  final cpf = stdin.readLineSync()!;

  final sucesso = service.cadastrarUsuario(nome, cpf);

  if (sucesso) {
    stdout.writeln();
    print("Usuário cadastrado com sucesso!");
    pause();
    clearScreen();
  } else {
    stdout.writeln();
    print("> CPF já cadastrado.");
    pause();
    clearScreen();
  }
}

void criarConta(UsuarioService usuarioService, ContaService contaService) {
  clearScreen();
  stdout.write("CPF do usuário: ");
  final cpf = stdin.readLineSync()!;

  if (usuarioService.buscarPorCpf(cpf) == null) {
    stdout.writeln();
    print("> Usuário não encontrado. Cadastre primeiro.");
    pause();
    clearScreen();
    return;
  }
  stdout.writeln();
  print("Tipo de conta:");
  print("1 - Conta Corrente");
  print("2 - Conta Poupança");

  stdout.write("> ");
  final tipo = stdin.readLineSync()!;

  final sucesso = contaService.criarConta(cpf: cpf, tipo: tipo);

  if (sucesso) {
    stdout.writeln();
    print("Conta criada com sucesso! Depósito inicial: R\$ 50,00");
    pause();
    clearScreen();
  } else {
    stdout.writeln();
    print("> Este CPF já possui conta.");
    pause();
    clearScreen();
  }
}

void listarContas(ContaService service) {
  clearScreen();
  if (service.contas.isEmpty) {
    print("> Nenhuma conta cadastrada.");
    pause();
    clearScreen();
    return;
  }

  for (var c in service.contas) {
    print("\n----------------------");
    c.imprimeDados();
  }
  pause();
  clearScreen();
}
