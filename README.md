# 🏦 Sistema Bancário em Dart

Projeto desenvolvido em **Dart (console)** com foco em **boas práticas de programação**, **orientação a objetos**, **polimorfismo** e **persistência de dados em JSON**.

Este sistema simula operações básicas de um banco, mantendo os dados salvos mesmo após o encerramento da aplicação.

---

## 📌 Funcionalidades

* Cadastro de usuários (CPF único)
* Criação de conta bancária

  * Conta Corrente
  * Conta Poupança
* Depósito
* Saque
* Transferência entre contas
* Extrato bancário com histórico de movimentações
* Persistência de dados em arquivos JSON

---

## 🧱 Arquitetura do Projeto

O projeto segue uma separação clara de responsabilidades:

```
lib/
├── models/
│   ├── usuario.dart
│   ├── conta.dart
│   ├── conta_corrente.dart
│   ├── conta_poupanca.dart
│   └── movimentacao.dart
│
├── services/
│   ├── usuario_service.dart
│   └── conta_service.dart
│
├── data/
│   ├── usuarios.json
│   └── contas.json
│
└── main.dart
```

---

## 🧠 Conceitos Aplicados

* **Orientação a Objetos**
* **Encapsulamento** (saldo protegido)
* **Polimorfismo** (`ContaCorrente` e `ContaPoupanca`)
* **Classe Abstrata** (`Conta`)
* **Persistência em JSON**
* **Separação de responsabilidades (Models / Services)**
* **Regra de negócio realista**

---

## 🔐 Regras de Negócio

* Um CPF só pode ter **uma conta**
* Conta só pode ser criada se o usuário existir
* Depósito inicial obrigatório de **R$ 50,00**
* Conta Corrente cobra taxa no saque
* Transferência só ocorre se o saque for bem-sucedido
* Todas as operações geram registro no extrato

---

## ▶️ Como Executar

1. Certifique-se de ter o **Dart SDK** instalado
2. Clone o repositório
3. No terminal, execute:

```bash
dart run
```

Os arquivos JSON serão criados automaticamente na pasta `data/`.

---

## 📄 Exemplo de Extrato

```
2025-08-10 | DEPOSITO | R$ 100.00
2025-08-10 | SAQUE | R$ 50.00
2025-08-10 | TRANSFERENCIA | R$ 30.00 -> CPF DESTINO
```

---

## 🚀 Possíveis Evoluções

* Validação real de CPF
* Exportação de extrato (CSV / PDF)
* Testes unitários
* Interface gráfica (Flutter)
* Autenticação por senha

---

## 👨‍💻 Autor

Projeto desenvolvido para fins de **estudo e prática em Dart**, simulando um sistema bancário real com foco em arquitetura limpa e regras de negócio.

---

✅ **Projeto finalizado e pronto para portfólio**

