class Usuario {
  String titular;
  String cpf;

  Usuario(this.titular, this.cpf);

  Map<String, dynamic> toMap() {
    return {'titular': titular, 'cpf': cpf};
  }

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(map['titular'], map['cpf']);
  }
}
