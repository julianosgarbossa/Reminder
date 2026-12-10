<div align="center">
  <img
    src="./Reminder/Resources/Assets.xcassets/AppIcon.appiconset/1024.png"
    alt="Ícone do app Reminder"
    width="140"
  />

  # Reminder

  Um aplicativo iOS para organizar medicamentos, cadastrar receitas e programar lembretes.

  [![Swift](https://img.shields.io/badge/Swift-5.0-F05138?style=flat-square&logo=swift&logoColor=white)](https://www.swift.org/)
  [![UIKit](https://img.shields.io/badge/UI-UIKit-2396F3?style=flat-square&logo=apple&logoColor=white)](https://developer.apple.com/documentation/uikit)
  [![Architecture](https://img.shields.io/badge/arquitetura-MVVM-8A2BE2?style=flat-square)](#arquitetura)
</div>

## 📱 Sobre o projeto

O **Reminder** é um aplicativo iOS voltado à organização da rotina de medicamentos. Após criar uma conta e realizar o login, o usuário pode cadastrar receitas com o nome do remédio, o horário inicial e a frequência de uso, além de consultar e excluir os registros salvos.

O app permite programar notificações locais em intervalos de uma, duas, quatro, seis, oito ou doze horas, ou uma vez ao dia. Também oferece a opção de usar o horário atual como início da receita, um guia no primeiro acesso ao cadastro e personalização do nome e da foto do usuário na tela inicial.

Desenvolvido em **Swift**, o projeto utiliza **UIKit com View Code** e arquitetura **MVVM**, com navegação centralizada em um **Coordinator**. A autenticação é feita com **Firebase Authentication**, as receitas são armazenadas localmente em **SQLite** e as preferências são mantidas em **UserDefaults**. O acesso salvo pode ser protegido por biometria com **LocalAuthentication**.

## 🖼️ Demonstração

<p align="center">
  <img src="./assets/01_Login.png" alt="Tela de login" width="18%" />
  <img src="./assets/02_Register.png" alt="Tela de cadastro de conta" width="18%" />
  <img src="./assets/03_Home.png" alt="Tela inicial com perfil e acesso às receitas" width="18%" />
  <img src="./assets/04_NewRecipe.png" alt="Tela de cadastro de receita" width="18%" />
  <img src="./assets/05_MyRecipes.png" alt="Lista de receitas cadastradas" width="18%" />
</p>

## ✨ Funcionalidades

- Cadastro e login por e-mail e senha com Firebase Authentication
- Opção de manter o acesso salvo e habilitar autenticação por biometria
- Personalização do nome e da foto do usuário na tela inicial
- Cadastro de receitas com medicamento, horário inicial e recorrência
- Opção de iniciar a receita no horário atual
- Listagem e exclusão de receitas armazenadas em SQLite
- Agendamento de notificações locais conforme a frequência escolhida
- Cancelamento das notificações pendentes ao excluir uma receita
- Guia de cadastro exibido no primeiro acesso, com ReminderFramework
- Animação de confirmação do cadastro com Lottie

## 🛠️ Tecnologias

| Tecnologia | Uso no projeto |
| --- | --- |
| Swift 5 | Linguagem principal |
| UIKit + View Code | Construção programática das telas e componentes |
| MVVM | Organização das responsabilidades das telas |
| Coordinator + Factory | Navegação e criação dos ViewControllers |
| Firebase Authentication | Cadastro e autenticação por e-mail e senha |
| LocalAuthentication | Autenticação biométrica para o acesso salvo |
| SQLite3 | Persistência local das receitas |
| UserDefaults | Armazenamento das preferências de acesso, nome, foto e estado do onboarding |
| UserNotifications | Agendamento e cancelamento de notificações locais |
| Lottie | Animação de confirmação do cadastro de receita |
| ReminderFramework | Componentes de checkbox e onboarding |
| Swift Package Manager | Gerenciamento das dependências externas |

<a id="arquitetura"></a>

## 🏗️ Arquitetura

O código está organizado por funcionalidades. Cada fluxo principal possui sua própria `ViewController`, `Screen` e `ViewModel`. As telas delegam as ações de navegação ao `FlowCoordinator`, que utiliza a `ViewControllerFactory` para criar os controladores e configurar seus delegates.

Modelos, serviços de persistência, recursos e componentes visuais ficam em camadas compartilhadas. O Design System reúne cores, tipografia, espaçamentos, imagens, ícones e componentes reutilizáveis.

```text
Reminder/
├── App/                            # Ciclo de vida e ponto de entrada
├── Coordinator/                    # Coordenação dos fluxos de navegação
├── Dependency Injection (Factory)/ # Criação e configuração dos ViewControllers
├── Features/                       # Telas e células organizadas por fluxo
├── Model/                          # Modelos de usuário e receita
├── Service/                        # Persistência com SQLite e UserDefaults
├── Design System/                  # Componentes e padrões visuais compartilhados
├── Resources/                      # Assets, textos localizados e animações Lottie
└── Utils/                          # Extensões e utilitários compartilhados
```

O fluxo de uma tela segue, de forma simplificada:

```text
Screen → ViewController ⇄ ViewModel → Firebase / SQLite / UserDefaults
                │             └──→ LocalAuthentication / UserNotifications
                └──→ FlowCoordinator → ViewControllerFactory
```

## 🚀 Como executar

O projeto está configurado com versão mínima de **iOS 26.5**. Utilize um Xcode com suporte a esse SDK e um simulador ou iPhone compatível.

1. Clone o repositório:

   ```bash
   git clone https://github.com/julianosgarbossa/Reminder.git
   cd Reminder
   ```

2. Crie um projeto no [Firebase Console](https://console.firebase.google.com/) e configure:

   - Adicione um app iOS com o Bundle ID `br.com.julianosgarbossa.Reminder`.
   - Em **Authentication → Sign-in method**, habilite **E-mail/senha**.
   - Baixe o `GoogleService-Info.plist` e coloque-o em `Reminder/GoogleService-Info.plist`.

3. Abra o projeto:

   ```bash
   open Reminder.xcodeproj
   ```

4. Aguarde o Swift Package Manager carregar as dependências: **Firebase**, **Lottie** e **ReminderFramework**.

5. Selecione o scheme `Reminder`, escolha um simulador compatível e execute com `⌘R`. Para executar em um iPhone, configure sua equipe de desenvolvimento em **Signing & Capabilities**.

6. Crie uma conta pela tela de cadastro e faça login para acessar as receitas.

> O `GoogleService-Info.plist` está incluído no `.gitignore`. Mantenha esse arquivo apenas no seu ambiente local e não o envie em commits.

> O agendamento de notificações locais está implementado, mas a versão atual ainda não solicita autorização para exibi-las. Essa solicitação deve ser adicionada ao fluxo do app para habilitar a entrega dos lembretes.

