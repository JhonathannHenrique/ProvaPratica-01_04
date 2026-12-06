# Controle de Leitura

## Descrição e Objetivo
O **Controle de Leitura** é um aplicativo mobile desenvolvido em Flutter com design moderno e interface intuitiva, que permite aos usuários gerenciar seus hábitos de leitura. O objetivo principal do aplicativo é simular um fluxo completo de cadastro, login estruturado e visualização/inserção de livros lidos, tudo funcionando via dados em memória (Mock) sem necessitar de banco de dados real. É voltado para demonstração de habilidades em desenvolvimento mobile e navegação avançada.

## Funcionalidades Implementadas
- **Design Moderno:** Interface de alta qualidade (Material 3) com gradientes, sombras suaves (Glassmorphism style) e navegação usando Slivers.
- **Autenticação Simulada (Mock):** Verificação de dados realistas usando estado global gerenciado através de um *Singleton*, exigindo cadastro vitalício válido em memória.
- **Cadastro e Login:** Cadastro de usuários validando e-mails duplicados e senhas.
- **Lista de Leitura:** Exibição da lista de livros através de um *CustomScrollView* e SliverAppBar na Home.
- **Criação de Registros:** Uma interface com formulário dedicado para a inclusão de novos livros lidos com nome, autor, data e pequeno resumo.
- **Detalhes do Livro:** Exibição detalhada ampliada ("Card estilo artigo") de um livro ao tocar sobre o registro na tela Home.
- **Navegação Segura e Restrita:** Impossibilidade de voltar para o login de forma indesejada através dos botões nativos do sistema (`PopScope`) e um botão de `Sair (Logout)` no app bar que realiza wipe total da árvore de telas do sistema.

## Descrição das Telas

### 1. Tela de Cadastro
Permite que novos usuários criem uma conta.
- **Campos:** Nome Completo, E-mail e Senha.
- **Funcionalidade:** Validação de formato de e-mail e tamanho mínimo de senha. Checa se o e-mail inserido já consta no cache (Mock State).

### 2. Tela de Login
Ponto de entrada do sistema.
- **Campos:** E-mail e Senha.
- **Funcionalidade:** Valida suas credenciais. Impede o acesso e alerta caso falhar, ou, em caso de sucesso, navega para a Home sem voltar para trás na árvore.

### 3. Tela Home (Biblioteca)
O painel de visualização dinâmico de leitura.
- **Funcionalidade:** Renderiza uma `SliverAppBar` contendo o nome do leitor. Exibe a lista de cards de livros e conta com um `FloatingActionButton` para adicionar um novo. Também dispõe do botão "Sair" top-right.

### 4. Tela Adicionar Livro
- **Funcionalidade:** Exibe um formulário minimalista para os dados literários (Título, Autor, Data e Resumo). Ao salvar, os dados são embutidos e inseridos no topo da livraria.

### 5. Tela de Detalhes do Livro
- **Funcionalidade:** É acessada com click num card. Ela formata o registro renderizado flutuante, e destaca o breve resumo das informações lidas.

## Conceitos e Ferramentas Utilizadas
- **Flutter & Dart:** Base de todo o projeto utilizando Material 3 Colors e layouts flexivos.
- **Gerenciamento de Estado Simplificado (Singleton Component):** Criação de uma classe `AppData` que mantém em memória local global uma lista de Usuários Criados, quem é o Usuário Logado, e lista dos Livros.
- **Componentes Customizados e Animações:** Utilização de `CustomScrollView` e `Slivers` (SliverAppBar, SliverList, SliverPadding) para rolagem fluída responsiva, além do `PopScope` de forma a controlar os gestos universais de sair.
- **Validação de Formulários:** Uso recorrente de `Form`, `GlobalKey<FormState>`, com o `SnackBar` para exibição de balões dinâmicos de sucesso/erro e TextFields com arredondamentos de inputs.

## Instruções para Executar o Projeto Localmente

1. Certifique-se de ter o Flutter em seu ambiente de desenvolvimento.
2. Navegue até o diretório via terminal:
   ```bash
   cd "provapratica01_04"
   ```
3. Instale as dependências:
   ```bash
   flutter pub get
   ```
4. Execute o projeto nos emuladores (ou MacOS nativo):
   ```bash
   flutter run
   ```

## Prints das Telas e Evidências

| Login / Cadastro | Listagem Home | Detalhes e Add |
| --- | --- | --- |
| <img src="https://github.com/user-attachments/assets/87178b62-ae00-4813-ab60-180fb001ecb5" width="400" alt="Login"> <br><br> <img src="https://github.com/user-attachments/assets/c6ea4b10-0bdd-4941-a491-d95ad2290338" width="400" alt="Cadastro"> | <img src="https://github.com/user-attachments/assets/cfd58840-16b5-45c6-92b7-8545f7d623f6" width="400" alt="Home"> | <img src="https://github.com/user-attachments/assets/22679eba-c21a-4222-98fe-7ac18908d8cf" width="400" alt="Detalhes"> |

---

Visão geral do repositório: [README da raiz](../README.md).

**Autor:** Jhonathan Henrique · [jhonathanhenrique.com.br](https://jhonathanhenrique.com.br) · [LinkedIn](https://www.linkedin.com/in/jhonathannhenrique/)
