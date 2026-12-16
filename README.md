# Elo Solidário

Base de um aplicativo Flutter para conectar pessoas a iniciativas de doação, com autenticação, estrutura modular e organização pensada para evolução do produto.

## Estado do projeto

Projeto em desenvolvimento. A base atual concentra autenticação, navegação, configuração do Firebase e a modelagem inicial do domínio de doações.

## Funcionalidades e estrutura

- Login e cadastro de usuários
- Firebase Authentication
- Cloud Firestore
- Navegação declarativa com GoRouter
- Gerenciamento de estado com Riverpod
- Separação por features
- Entidades, modelos, repositórios e casos de uso para doações
- Configuração de ambiente/flavor do aplicativo

## Tecnologias

- Flutter e Dart
- Firebase Core, Auth e Cloud Firestore
- Riverpod
- GoRouter
- UUID

## Arquitetura

```text
lib/
  flavors/
  src/
    features/
      auth/
      donations/
        data/
        domain/
    shared/
```

A organização separa apresentação, domínio e dados para facilitar manutenção, testes e crescimento das funcionalidades.

## Como executar

Pré-requisitos: Flutter instalado e um projeto Firebase configurado para as plataformas desejadas.

```bash
flutter pub get
flutter run
```

## Próximos passos

- Fluxo completo de criação e acompanhamento de doações
- Listagem e filtros de campanhas
- Testes unitários e de widget
- Capturas de tela e demonstração do aplicativo
