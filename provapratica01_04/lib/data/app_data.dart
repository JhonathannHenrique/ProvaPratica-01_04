import '../models/livro.dart';

class AppUser {
  final String nome;
  final String email;
  final String senha;

  AppUser({required this.nome, required this.email, required this.senha});
}

class AppData {
  static final AppData _instance = AppData._internal();
  factory AppData() => _instance;
  AppData._internal();

  List<AppUser> usuarios = [];
  AppUser? usuarioLogado;

  List<Livro> livrosLidos = [
    Livro(
      titulo: "Turma da Mônica",
      autor: "Mauricio de Sousa",
      dataLeitura: "12/03/2026",
      resumo: "As clássicas aventuras de Mônica, Cebolinha, Cascão e Magali no Bairro do Limoeiro, ícone absoluto dos gibis brasileiros.",
    ),
    Livro(
      titulo: "O Menino Maluquinho",
      autor: "Ziraldo",
      dataLeitura: "05/03/2026",
      resumo: "A história de um menino muito alegre e criativo que vive a infância intensamente e usa uma panela na cabeça.",
    ),
    Livro(
      titulo: "Reinações de Narizinho",
      autor: "Monteiro Lobato",
      dataLeitura: "20/02/2026",
      resumo: "O livro que inicia as aventuras no Sítio do Picapau Amarelo, apresentando a boneca Emília e o mundo fantástico do folclore brasileiro.",
    ),
    Livro(
      titulo: "Marcelo, Marmelo, Martelo",
      autor: "Ruth Rocha",
      dataLeitura: "10/02/2026",
      resumo: "Um clássico que mostra a curiosidade de uma criança que decide reinventar o nome das coisas ao seu redor.",
    ),
    Livro(
      titulo: "Lendas Brasileiras",
      autor: "Luís da Câmara Cascudo",
      dataLeitura: "01/02/2026",
      resumo: "Uma coletânea essencial das histórias que formam a identidade cultural do Brasil, como o Saci-Pererê, a Iara e o Curupira.",
    ),
  ];
}