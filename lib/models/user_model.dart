class UserModel {
  
  String id;
  String nomeEmpresa;
  String responsavel;
  String email;
  String setor;

  UserModel({
    required this.id,
    required this.nomeEmpresa,
    required this.responsavel,
    required this.email,
    required this.setor,
  });

  // Converter para Map (Firebase)

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nomeEmpresa': nomeEmpresa,
      'responsavel': responsavel,
      'email': email,
      'setor': setor,
    };
  }

  // Converter Firebase → objeto

  factory UserModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return UserModel(
      id: map['id'] ?? '',
      nomeEmpresa: map['nomeEmpresa'] ?? '',
      responsavel: map['responsavel'] ?? '',
      email: map['email'] ?? '',
      setor: map['setor'] ?? '',
    );
  }
}