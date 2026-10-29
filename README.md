# Academia de Magia: RPG em Swift

![Swift](https://img.shields.io/badge/Swift-F05138?style=flat&logo=swift&logoColor=white)
![Plataforma](https://img.shields.io/badge/plataforma-terminal-555555?style=flat)
![Status](https://img.shields.io/badge/status-conclu%C3%ADdo-2ea44f?style=flat)

Jogo de RPG por turnos jogado no terminal, desenvolvido como desafio final do workshop da **Apple Developer Academy | Senac**.

Você é um jovem aprendiz da Academia de Magia. Criaturas perigosas começaram a aparecer perto da Academia, e o seu primeiro teste prático é enfrentá-las usando os feitiços do seu grimório, sem deixar a vida ou a mana acabarem.

## Como jogar

1. No menu, escolha **1 - Jogar**.
2. Digite o nome do seu personagem.
3. Em cada turno, digite o número do feitiço que quer lançar.
4. O inimigo contra-ataca em seguida, com dano aleatório entre **10 e 25**.
5. Vença os quatro inimigos em sequência para salvar a Academia.

Depois de cada vitória, o personagem descansa e recupera **30% da vida máxima** e **35% da mana máxima**. Se a vida chegar a zero, o jogo termina.

### Personagem

| Atributo | Valor inicial |
|---|---|
| Vida | 175 |
| Mana | 225 |

### Feitiços

| Nº | Feitiço | Elemento | Dano | Custo de mana |
|---|---|---|---|---|
| 0 | Bola de Fogo | Fogo | 25 | 20 |
| 1 | Jato de Água | Água | 20 | 15 |
| 2 | Muralha de Pedra | Terra | 15 | 10 |
| 3 | Lâmina de Vento | Vento | 18 | 12 |

### Inimigos

| Ordem | Inimigo | Vida |
|---|---|---|
| 1 | Goblin Feiticeiro | 60 |
| 2 | Lobo Sombrio | 80 |
| 3 | Golem de Pedra | 120 |
| 4 | Lich (chefe final) | 200 |

O desafio é administrar a mana: os feitiços mais fortes custam mais, e a recuperação entre as batalhas é parcial.

## Como executar

É preciso ter o [Swift](https://www.swift.org/install/) instalado (no macOS ele já vem com o Xcode; também funciona no Linux e no Windows).

```bash
git clone https://github.com/joongama/RPG-swift.git
cd RPG-swift
swift main.swift
```

Outra opção é compilar e depois executar:

```bash
swiftc main.swift -o rpg
./rpg
```

Também é possível abrir o arquivo em um projeto **Command Line Tool** no Xcode e rodar por lá.

Ao iniciar, aparece o menu:

```text
===== Academia de Magia =====
1 - Jogar
2 - Créditos
3 - Sair
Escolha uma opção:
```

## Conceitos praticados

- **Programação orientada a objetos:** classes `Personagem`, `Inimigo` e `Feitico`, cada uma com seus atributos e comportamentos (`usarFeitico`, `receberDano`, `atacar`, `estaVivo`).
- **Coleções:** array para o grimório e para a sequência de inimigos, e dicionário para montar os feitiços.
- **Controle de fluxo:** laço de batalha com `while`, menu com `switch` e repetição das batalhas com `for`.
- **Entrada do usuário:** leitura com `readLine()`, conversão segura com `Int(...)` e validação da escolha.
- **Regras de jogo:** custo de mana, limite de vida e mana, recuperação percentual e dano aleatório com `Int.random(in:)`.

## Estrutura

```text
RPG-swift/
└── main.swift   # classes, batalhas, história, menu e início do jogo
```

## Possíveis melhorias

- Usar o elemento de cada feitiço para criar fraquezas e resistências nos inimigos.
- Adicionar inicializadores (`init`) às classes.
- Voltar ao menu após uma derrota, em vez de encerrar o programa.
- Separar o código em arquivos por responsabilidade.

## Autor

**João Pedro Gama Nascimento**: estudante de Análise e Desenvolvimento de Sistemas no Senac.

[LinkedIn](https://www.linkedin.com/in/joaopedrogamanascimento) · [GitHub](https://github.com/joongama)
