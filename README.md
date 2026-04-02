# Controle de Leitura

Este é um projeto prático desenvolvido para a disciplina de Desenvolvimento para Dispositivos Móveis. O objetivo da atividade é um mini aplicativo em Flutter para revisar e consolidar os conceitos estudados em aula, por meio da criação de um aplicativo de controle de leitura pessoal, permitindo que o usuário se cadastre, faça login e visualize seus últimos livros lidos.

## Aluno
* **Nome:** [Felipe Gabriel Schmitt]
* **Turma:** 5ª Fase Análise e Desenvolvimento de Sistemas 2026/1 - Faculdade Senac Joinville

---

## Screenshots do projeto

### 1. Cadastro de Usuário

![Cadastro](./images/cadastro.png)

### 2. Login

![Login](./images/login.png)

### 3. Home

![Home](./images/home.png)

---

## Funcionalidades implementadas

- Cadastro de usuário com nome, e-mail e senha
- Login com validação de e-mail e senha
- Redirecionamento automático para a tela Home após cadastro ou login
- Exibição de mensagem de boas-vindas personalizada com o nome do usuário
- Listagem dos últimos 5 livros lidos com título e autor
- Bloqueio de retorno à tela de login após autenticação

---

## Descrição das Telas

### Cadastro (`cadastro_screen.dart`)
Tela responsável pelo registro de novos usuários. O usuário preenche nome, e-mail e senha. Ao salvar, o usuário é adicionado à lista em memória e redirecionado diretamente para a Home, sem possibilidade de voltar ao fluxo de autenticação.

### Login (`login_screen.dart`)
Tela inicial do aplicativo. O usuário informa e-mail e senha, que são validados contra a lista de usuários cadastrados em memória. Em caso de sucesso, é redirecionado para a Home. Em caso de falha, uma mensagem de erro é exibida via `SnackBar`. Também possui um botão de acesso à tela de cadastro.

### Home (`home_screen.dart`)
Tela principal do aplicativo, acessível somente após autenticação. Exibe uma mensagem de boas-vindas com o nome do usuário logado e lista os últimos 5 livros lidos utilizando `ListView`. O botão de voltar é removido da `AppBar`, impedindo o retorno à tela de login.

---

## Conceitos utilizados

- **Flutter & Dart** — framework e linguagem utilizados no desenvolvimento do aplicativo
- **StatefulWidget / StatelessWidget** — gerenciamento de estado local nas telas de cadastro e login
- **TextEditingController** — captura e controle dos valores dos campos de texto
- **Navigator** — navegação entre telas com `pushNamed`, `pushNamedAndRemoveUntil` e `onGenerateRoute`
- **arguments (rotas nomeadas)** — passagem do objeto `Usuario` logado entre telas via `settings.arguments`
- **SnackBar** — exibição de mensagens de erro e feedback ao usuário
- **ListView.separated** — listagem dos livros com separadores entre os itens
- **Lista em memória** — armazenamento temporário dos usuários cadastrados via variável global (`usuarios_data.dart`)
- **automaticallyImplyLeading: false** — remoção do botão de voltar na AppBar da Home

---

## Como executar o projeto

Siga as instruções abaixo para rodar o projeto localmente em sua máquina.

### Pré-requisitos
Certifique-se de ter o [Flutter SDK](https://flutter.dev/docs/get-started/install) instalado e configurado corretamente no seu ambiente.

### Passos

1. Clone este repositório:
```bash
git clone git@github.com:Felipe-G-Schmitt/bookcontrolapp.git
```

2. Acesse a pasta do projeto:
```bash
cd .\bookcontrolapp\
```

3. Instale as dependências do projeto:
```bash
flutter pub get
```

4. Execute o aplicativo:
```bash
flutter run
```