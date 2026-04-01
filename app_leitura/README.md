# 📚 Controle de Leitura — Flutter

Aplicativo mobile desenvolvido como **avaliação prática** da disciplina de Desenvolvimento Mobile com Flutter no **SENAC Joinville**.

O app simula um controle de leitura pessoal com cadastro de usuário, login fictício e visualização dos últimos livros lidos.

---

## 🎯 Objetivo

Aplicar na prática os conceitos estudados em aula: widgets, gerenciamento de estado com `setState`, navegação entre telas com `Navigator` e organização de projeto em Flutter.

---

## ✅ Funcionalidades Implementadas

- Cadastro de usuário com Nome, E-mail e Senha
- Validação dos campos (campos vazios, e-mail inválido, senha curta)
- Login fictício validando os dados do cadastro
- Navegação do Login para a Home sem possibilidade de voltar
- Tela Home com boas-vindas personalizadas pelo nome do usuário
- Lista com os últimos 5 livros lidos (título, autor e gênero)
- Toggle de visibilidade da senha em ambas as telas
- Feedback de erro com mensagem visual

---

## 🖥️ Descrição das Telas

### Tela de Cadastro
Primeira tela do app. O usuário preenche Nome, E-mail e Senha. Após validação, navega para a Tela de Login passando os dados do usuário via construtor.

**Validações:**
- Todos os campos obrigatórios
- E-mail deve conter `@` e `.`
- Senha mínima de 6 caracteres

### Tela de Login
Recebe os dados do usuário cadastrado e valida se o e-mail e senha informados conferem. Em caso de sucesso, navega para a Home usando `Navigator.pushAndRemoveUntil`, removendo toda a pilha de navegação — o usuário não consegue voltar para o Login usando o botão de voltar do dispositivo.

### Tela Home
Exibe a mensagem de boas-vindas com o primeiro nome do usuário e a lista dos últimos 5 livros lidos via `ListView` (`SliverList`). Cada item exibe título, autor, gênero e uma cor temática única. Como a pilha foi limpa na navegação, não há como retornar ao Login.

---

## 🧠 Conceitos Utilizados

| Conceito | Onde é aplicado |
|---|---|
| `StatefulWidget` + `setState` | Cadastro e Login (erro, visibilidade de senha) |
| `TextEditingController` | Todos os campos de texto |
| `Navigator.push` | Cadastro → Login |
| `Navigator.pushAndRemoveUntil` | Login → Home (sem volta) |
| Passagem de dados entre telas | `Usuario` passado via construtor |
| `ListView` / `SliverList` | Lista de livros na Home |
| Validação de formulário | Cadastro e Login |
| Organização em `models/` e `screens/` | Todo o projeto |

---

## 🗂 Estrutura do Projeto

```
lib/
├── main.dart
├── models/
│   └── usuario.dart          # Classe com nome, e-mail e senha
└── screens/
    ├── cadastro_screen.dart  # Tela 1 — Cadastro
    ├── login_screen.dart     # Tela 2 — Login
    └── home_screen.dart      # Tela 3 — Home com lista de livros
```

---

## 🚀 Como Executar

**Pré-requisito:** Flutter SDK `>=3.0.0`

```bash
# Instalar dependências
flutter pub get

# Rodar o app
flutter run
```

**Fluxo de uso:**
1. Preencha nome, e-mail e senha na tela de Cadastro
2. Toque em **Cadastrar**
3. Na tela de Login, informe o mesmo e-mail e senha
4. Toque em **Entrar** para acessar a Home

---

## 📦 Dependências

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.6
```

Sem pacotes externos — tudo com Flutter puro.

---

*Projeto acadêmico — SENAC Joinville*