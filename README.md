# Grano

App iOS nativo para entusiastas de cafés especiais — controle seu estoque de grãos, acompanhe receitas passo a passo com timer em tempo real e avalie suas extrações.

![iOS](https://img.shields.io/badge/iOS-26.5-black?logo=apple&logoColor=white)
![Swift](https://img.shields.io/badge/Swift-5-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-blue?logo=swift&logoColor=white)
![SwiftData](https://img.shields.io/badge/SwiftData-persistence-purple)
[![App Store](https://img.shields.io/badge/App_Store-Grano-0D96F6?logo=app-store&logoColor=white)](https://apps.apple.com/br/app/grano/id6817395906)

## Sobre o projeto

O **Grano** foi desenvolvido durante a **Apple Developer Academy | UFPE** (ago–out/2026) por uma equipe multidisciplinar, percorrendo todo o ciclo de produto: pesquisa com usuários, prototipação, desenvolvimento em Swift/SwiftUI, testes e publicação oficial na App Store.

O aplicativo reúne em um só lugar a gestão de grãos, guias de preparo com cronômetro integrado e um diário de avaliações para ajudar quem prepara cafés especiais a repetir bons resultados e ajustar extrações com mais precisão.

## Funcionalidades

O aplicativo é organizado em três abas principais, além do fluxo inicial de boas-vindas:

- **Café (Diário e Avaliações)**
  - Registro de extrações com foto, nota em estrelas, grão utilizado, método de preparo, quantidade de xícaras, ingredientes e comentários.
  - Histórico agrupado por data (hoje, esta semana, mês passado e anteriores).
  - Diagnóstico rápido de problemas de sabor (*muito amargo*, *muito ácido*, *muito fraco*, *aguado*, *pouco doce*) com sugestões práticas de ajuste na extração.

- **Preparo (Métodos e Timer)**
  - 6 métodos pré-configurados: **V60**, **Chemex**, **Prensa Francesa**, **AeroPress**, **Kalita Wave** e **Clever Dripper**, com detalhes e proporções de referência.
  - Criação de receitas personalizadas definindo nome, proporção café/água e etapas.
  - Cronômetro interativo passo a passo com controles para iniciar, pausar, pular etapa e reiniciar.

- **Grão (Catálogo e Estoque)**
  - Cadastro de grãos com nome, marca, descrição, foto e avaliação em estrelas.
  - Atributos de **torra** (*clara*, *média*, *escura*), **moagem** (*em grão* ou *moído*) e **notas sensoriais** (*frutadas*, *doces*, *florais*, *castanhas e sementes*, *achocolatadas*, *herbais*, *especiarias*, *cítricas*).
  - Controle de estoque em gramas (`initialGram` / `currentGram`) integrado ao consumo das extrações.

- **Onboarding e Dicas**
  - Fluxo inicial de apresentação (`OnboardingView`) exibido no primeiro acesso.
  - Dicas contextuais na interface usando `TipKit`.

## Tecnologias utilizadas

- **Swift 5**
- **SwiftUI** (interface declarativa)
- **SwiftData** (persistência local dos modelos `Bean`, `Brew` e `Coffee`)
- **TipKit** (dicas contextuais)
- **Xcode** (build, execução e testes)

O código é organizado por módulos de funcionalidade (*feature-based*), com separação entre `Models`, `Router` e `Features` (`View`, `Components`, `Sheets` e `ViewModel`).

## Estrutura do projeto

```text
Grano-App/
├── Grano.xcodeproj/
├── Grano/
│   ├── Router/               # Ponto de entrada (GranoApp) e navegação (TabBar)
│   ├── Models/               # Modelos SwiftData (Bean, Brew, Coffee, Step) e constantes
│   └── Features/
│       ├── Coffee/           # Diário de cafés, avaliações, onboarding e componentes
│       ├── Brew/             # Métodos, receitas personalizadas e timer passo a passo
│       ├── Bean/             # Catálogo, cadastro e controle de estoque de grãos
│       └── CoreComponents/   # Componentes compartilhados e dicas (TipKit)
└── Tests/
    └── CountdownTests.swift  # Verificações da lógica do cronômetro (BrewCountdown)
```

## Como executar localmente

### Pré-requisitos
- macOS com **Xcode** compatível com o deployment target do projeto (**iOS 26.5**).
- Simulador iOS ou dispositivo físico com iOS compatível.

### Passos
1. Clone o repositório:
   ```bash
   git clone https://github.com/joao-vmoraes/Grano-App.git
   cd Grano-App
   ```
2. Abra o projeto no Xcode:
   ```bash
   open Grano.xcodeproj
   ```
3. Selecione o scheme `Grano` e escolha um simulador (ou dispositivo físico).
4. Pressione `Cmd + R` para compilar e executar o aplicativo.

## App Store

O **Grano** está disponível gratuitamente na App Store:

- [Grano na App Store](https://apps.apple.com/br/app/grano/id6817395906)

## Equipe

Desenvolvido na **Apple Developer Academy | UFPE** por:

- [@joao-vmoraes](https://github.com/joao-vmoraes)
- [@deblemos](https://github.com/deblemos)
- [@luisamsimoes](https://github.com/luisamsimoes)
- [@Cla-Sou](https://github.com/Cla-Sou)
- [@julianoctvaz](https://github.com/julianoctvaz)
