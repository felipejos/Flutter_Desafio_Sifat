# Tarefas++ - App de Gerenciamento de Tarefas

Um aplicativo Flutter desenvolvido para o desafio Sifat, focado em gerenciamento de tarefas com sistema de autenticação de usuários e armazenamento local de dados.

## 📋 Descrição

O **Tarefas++** é um aplicativo mobile que permite aos usuários gerenciar suas tarefas diárias de forma organizada e eficiente. Com uma interface intuitiva e recursos essenciais, o app ajuda a manter a produtividade em alta.

### 🎯 Funcionalidades Principais

- **🔐 Sistema de Autenticação**: Login de usuários com validação
- **📝 Gerenciamento de Tarefas**: Criar, editar, visualizar e excluir tarefas
- **✅ Controle de Status**: Marcar tarefas como concluídas ou pendentes
- **📅 Datas de Vencimento**: Definir e acompanhar prazos das tarefas
- **💾 Armazenamento Local**: Banco de dados SQLite para persistência de dados
- **🎨 Interface Intuitiva**: Design moderno e amigável com Material Design

## 🛠️ Tecnologias Utilizadas

- **Flutter**: Framework principal para desenvolvimento multiplataforma
- **Dart**: Linguagem de programação
- **SQLite**: Banco de dados local via pacote `sqflite`
- **Material Design**: Sistema de design do Google
- **intl**: Formatação de datas e internacionalização

## 📱 Pré-requisitos

- Flutter SDK (versão 3.8.1 ou superior)
- Dart SDK
- Android Studio / VS Code com extensões Flutter
- Emulador Android ou dispositivo físico para testes

## 🚀 Instalação e Execução

### 1. Clone o repositório
```bash
git clone <URL-DO-REPOSITORIO>
cd desafio_sifat
```

### 2. Instale as dependências
```bash
flutter pub get
```

### 3. Execute o aplicativo
```bash
flutter run
```

### 4. Build para produção (opcional)
```bash
# Android
flutter build apk

# iOS
flutter build ios
```

## 📂 Estrutura do Projeto

```
lib/
├── datasources/          # Fontes de dados
├── helper/              # Classes auxiliares (DatabaseHelper)
├── model/               # Modelos de dados (TarefasModel, UsuarioModel)
├── page/                # Telas do aplicativo
│   ├── login/           # Telas de autenticação
│   ├── tarefas/         # Telas de gerenciamento de tarefas
│   └── usuarios/        # Telas de usuários
└── main.dart            # Ponto de entrada do aplicativo
```

## 💾 Banco de Dados

O aplicativo utiliza SQLite para armazenamento local com duas tabelas principais:

- **usuarios**: Armazena informações dos usuários
- **tarefas**: Armazena as tarefas com vínculo ao usuário

## 🎨 Assets

- `assets/image/logo.png`: Logo do aplicativo
- `assets/image/homem.png`: Imagem ilustrativa da tela inicial

## 📱 Screenshots

*(Adicione screenshots do aplicativo quando disponível)*

## 🔧 Configuração

O aplicativo está configurado para:
- Locale: `pt_BR` (português brasileiro)
- Tema: Material Design com cor primária azul claro
- Debug banner desativado

## 🤝 Contribuição

Contribuições são bem-vindas! Sinta-se à vontade para:
- Reportar bugs
- Sugerir melhorias
- Enviar pull requests

## 📄 Licença

Este projeto foi desenvolvido como parte do desafio Sifat.

## 📞 Contato

Desenvolvido para o desafio Sifat - [17 99196-1956]

---

**Versão**: 1.0.0+1
