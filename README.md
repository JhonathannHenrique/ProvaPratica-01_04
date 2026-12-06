# Controle de Leitura — Flutter

Aplicativo Flutter para registrar livros lidos, com cadastro de usuário, login, lista de leitura, inclusão de novos livros e tela de detalhes. Todos os dados ficam em memória (sem banco de dados), simulando o fluxo completo de um app com autenticação.

Projeto acadêmico: **prova prática** de desenvolvimento mobile em Flutter do curso de Análise e Desenvolvimento de Sistemas.

O projeto Flutter fica na pasta [`provapratica01_04/`](provapratica01_04).

## Prints

| Login / Cadastro | Home | Detalhes |
| --- | --- | --- |
| <img src="https://github.com/user-attachments/assets/87178b62-ae00-4813-ab60-180fb001ecb5" width="400" alt="Login"> <br><br> <img src="https://github.com/user-attachments/assets/c6ea4b10-0bdd-4941-a491-d95ad2290338" width="400" alt="Cadastro"> | <img src="https://github.com/user-attachments/assets/cfd58840-16b5-45c6-92b7-8545f7d623f6" width="400" alt="Home"> | <img src="https://github.com/user-attachments/assets/22679eba-c21a-4222-98fe-7ac18908d8cf" width="400" alt="Detalhes"> |

## Telas

| Tela | O que faz |
| --- | --- |
| **Login** | Pede e-mail e senha e confere com os usuários cadastrados. Em caso de erro, mostra "Acesso negado" numa `SnackBar`; em caso de sucesso, substitui a tela pela Home (`pushReplacement`). Tem atalho para o cadastro |
| **Cadastro** | Nome, e-mail e senha. Valida e-mail (precisa conter `@`) e senha (mínimo de 6 caracteres) e impede e-mail repetido |
| **Home (biblioteca)** | `SliverAppBar` com "Olá, <nome>!", lista de livros em cards, botão flutuante "Novo Livro" e botão de sair |
| **Novo livro** | Formulário com título, autor, data de finalização e resumo, todos obrigatórios. O livro novo entra no topo da lista |
| **Detalhes** | Card com título, autor, data de finalização e o resumo ("Sobre o Livro") |

Ao abrir o app, a lista já vem com cinco livros de exemplo da literatura brasileira. Não há usuário pré-cadastrado: é preciso criar uma conta antes de entrar.

## Navegação

```
Login ──▶ Cadastro ──(volta ao concluir)──▶ Login
Login ──(pushReplacement)──▶ Home ──▶ Novo livro ──(retorna true)──▶ Home atualizada
                              Home ──▶ Detalhes
                              Home ──(Sair: pushAndRemoveUntil)──▶ Login
```

- Na Home, o `PopScope` com `canPop: false` impede voltar para o login pelo botão ou gesto de voltar do sistema.
- O botão **Sair** limpa o usuário logado e remove todas as telas da pilha com `pushAndRemoveUntil`.

## Conceitos de Flutter praticados

- **Estado global simples com Singleton:** a classe `AppData` mantém em memória a lista de usuários, o usuário logado e a lista de livros.
- **Formulários:** `Form`, `GlobalKey<FormState>`, `TextFormField` com validadores e `SnackBar` para sucesso e erro.
- **Navegação em pilha:** `push`, `pop` com retorno de valor, `pushReplacement` e `pushAndRemoveUntil`.
- **Controle do botão voltar** com `PopScope`.
- **Rolagem com Slivers:** `CustomScrollView`, `SliverAppBar`, `SliverList` e `SliverPadding`.
- **Tema Material 3** personalizado (cores, campos arredondados e botões).

## Estrutura

```
provapratica01_04/lib/
├── main.dart                         # Tema e tela inicial (Login)
├── data/
│   └── app_data.dart                 # Singleton com usuários, usuário logado e livros
├── models/
│   └── livro.dart                    # Modelo Livro
└── screens/
    ├── login_screen.dart
    ├── cadastro_screen.dart
    ├── home_screen.dart
    ├── adicionar_livro_screen.dart
    └── detalhe_livro_screen.dart
```

## Como rodar

Pré-requisito: [Flutter](https://docs.flutter.dev/get-started/install) instalado e um emulador, aparelho ou desktop configurado.

```bash
git clone https://github.com/JhonathannHenrique/ProvaPratica-01_04.git
cd ProvaPratica-01_04/provapratica01_04
flutter pub get
flutter run
```

O app usa apenas o SDK do Flutter (sem pacotes externos além do `cupertino_icons`).

---

**Autor:** Jhonathan Henrique · [jhonathanhenrique.com.br](https://jhonathanhenrique.com.br) · [LinkedIn](https://www.linkedin.com/in/jhonathannhenrique/)
