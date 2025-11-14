//
//  main.swift
//  RPG
//
//  Created by JOAO PEDRO GAMA NASCIMENTO on 14/11/25.
//
import Foundation

class Feitico {
    var nome: String = ""
    var elemento: String = ""
    var dano: Int = 0
    var custoMana: Int = 0
}


class Personagem {
    var nome: String = ""
    var vidaMaxima: Int = 175
    var vidaAtual: Int = 175
    var manaMaxima: Int = 225
    var manaAtual: Int = 225
    var spellBook: [Feitico] = []


    func podeUsar(_ f: Feitico) -> Bool {
        return manaAtual >= f.custoMana
    }


    func usarFeitico(_ f: Feitico, contra inimigo: Inimigo) {
        if !podeUsar(f) {
            print("Mana insuficiente para usar esse feitiço.")
            return
        }
        manaAtual -= f.custoMana
        inimigo.receberDano(f.dano)
        print("Você lançou \(f.nome) causando \(f.dano) de dano.")
    }


    func receberDano(_ quantidade: Int) {
        vidaAtual -= quantidade
        if vidaAtual < 0 { vidaAtual = 0 }
    }


    func estaVivo() -> Bool {
        return vidaAtual > 0
    }
}


class Inimigo {
    var nome: String = ""
    var vidaMaxima: Int = 0
    var vidaAtual: Int = 0


    func atacar(jogador: Personagem) {
        let dano = Int.random(in: 10...25)
        jogador.receberDano(dano)
        print("\(nome) atacou causando \(dano) de dano.")
    }


    func receberDano(_ quantidade: Int) {
        vidaAtual -= quantidade
        if vidaAtual < 0 { vidaAtual = 0 }
    }


    func estaVivo() -> Bool {
        return vidaAtual > 0
    }
}


// BATALHAS


func batalha(jogador: Personagem, inimigo: Inimigo) {
    print("\nVoçe encontrou \(inimigo.nome). A batalha começou!!.")


    while jogador.estaVivo() && inimigo.estaVivo() {
        print("\nSua vida: \(jogador.vidaAtual)/\(jogador.vidaMaxima) | Mana: \(jogador.manaAtual)/\(jogador.manaMaxima)")
        print("Vida do inimigo: \(inimigo.vidaAtual)/\(inimigo.vidaMaxima)")


        print("\nEscolha um feitiço:")
        for (i, f) in jogador.spellBook.enumerated() {
            print("[\(i)] \(f.nome) - Dano: \(f.dano), Mana: \(f.custoMana)")
        }


        if let entrada = readLine(), let escolha = Int(entrada), escolha >= 0 && escolha < jogador.spellBook.count {
            let f = jogador.spellBook[escolha]
            if jogador.podeUsar(f) {
                jogador.usarFeitico(f, contra: inimigo)
            } else {
                print("Você não pode usar este feitiço agora (mana insuficiente).")
            }
        } else {
            print("Escolha inválida.")
        }


        if inimigo.estaVivo() {
            inimigo.atacar(jogador: jogador)
        }
    }


    if !jogador.estaVivo() {
        print("\nVocê foi derrotado. A Academia caiu nas trevas.")
        exit(0)
    } else {
        print("\nVocê derrotou \(inimigo.nome).")
    }
}

func recuperarAposBatalha(jogador: Personagem) {
    let curaVida = Int(Double(jogador.vidaMaxima) * 0.30)
    jogador.vidaAtual = min(jogador.vidaAtual + curaVida, jogador.vidaMaxima)


    let recuperaMana = Int(Double(jogador.manaMaxima) * 0.35)
    jogador.manaAtual = min(jogador.manaAtual + recuperaMana, jogador.manaMaxima)


    print("\nVocê descansa e recupera forças.")
    print("Vida recuperada: +\(curaVida)   Mana recuperada: +\(recuperaMana)")
    print("Vida atual: \(jogador.vidaAtual)/\(jogador.vidaMaxima)   Mana atual: \(jogador.manaAtual)/\(jogador.manaMaxima)")
}

// HISTÓRIA

func historiaInicial(nome: String) {
    print("""
    
Você é \(nome), um jovem aprendiz da Academia de Magia.
Seu maior sonho é se tornar um mago poderoso, capaz de proteger todos à sua volta.


Após anos de estudo, hoje é seu primeiro teste prático real.


Os professores explicaram que criaturas perigosas começaram a surgir perto da Academia.
Há rumores de uma energia sombria crescendo na floresta.


Chegou a hora de provar se \(nome) é digno ou não do título de mago.


""")
}

// MENU

func menu() {
    while true {
        print("\n===== Academia de Magia =====")
        print("1 - Jogar")
        print("2 - Créditos")
        print("3 - Sair")


        print("Escolha uma opção:", terminator: " ")
        let op = readLine() ?? ""


        switch op {
        case "1":
            iniciarJogo()
        case "2":
            print("\nDesenvolvido por João Pedro Gama!")
        case "3":
            print("\nEncerrando...")
            exit(0)
        default:
            print("\nOpção inválida. Tente novamente.")
        }
    }
}


// INÍCIO DO JOGO


func iniciarJogo() {
    let jogador = Personagem()
    print("\nDigite o nome do seu personagem:")
    jogador.nome = readLine() ?? "Mago"


    historiaInicial(nome: jogador.nome)


// Dicionário de feitiços
    let feiticos: [String: Feitico] = [
        "fogo": Feitico(),
        "agua": Feitico(),
        "terra": Feitico(),
        "vento": Feitico()
    ]


    feiticos["fogo"]?.nome = "Bola de Fogo"
    feiticos["fogo"]?.elemento = "Fogo"
    feiticos["fogo"]?.dano = 25
    feiticos["fogo"]?.custoMana = 20


    feiticos["agua"]?.nome = "Jato de Água"
    feiticos["agua"]?.elemento = "Água"
    feiticos["agua"]?.dano = 20
    feiticos["agua"]?.custoMana = 15


    feiticos["terra"]?.nome = "Muralha de Pedra"
    feiticos["terra"]?.elemento = "Terra"
    feiticos["terra"]?.dano = 15
    feiticos["terra"]?.custoMana = 10


    feiticos["vento"]?.nome = "Lâmina de Vento"
    feiticos["vento"]?.elemento = "Vento"
    feiticos["vento"]?.dano = 18
    feiticos["vento"]?.custoMana = 12


    jogador.spellBook = [feiticos["fogo"]!, feiticos["agua"]!, feiticos["terra"]!, feiticos["vento"]!]


    print("\nVocê decide testar suas habilidades enfrentando criaturas próximas à Academia.")
    print("\nVoçê acaba de achar um inimigo, CUIDADO!!!")

    let inimigos: [Inimigo] = [
        {
            let goblin = Inimigo()
            goblin.nome = "Goblin Feiticeiro"
            goblin.vidaMaxima = 60
            goblin.vidaAtual = 60
            return goblin
        }(),
        {
            let lobo = Inimigo()
            lobo.nome = "Lobo Sombrio"
            lobo.vidaMaxima = 80
            lobo.vidaAtual = 80
            return lobo
        }(),
        {
            let golem = Inimigo()
            golem.nome = "Golem de Pedra"
            golem.vidaMaxima = 120
            golem.vidaAtual = 120
            return golem
        }(),
        {
            let lich = Inimigo()
            lich.nome = "Lich"
            lich.vidaMaxima = 200
            lich.vidaAtual = 200
            return lich
        }()
    ]


    for (index, inimigo) in inimigos.enumerated() {
        batalha(jogador: jogador, inimigo: inimigo)
        if index < inimigos.count - 1 {
            recuperarAposBatalha(jogador: jogador)
        }
    }


// Final
    print("""
Ao derrotar o Lich voçê descobre que ele que estava por traz dos monstros na floresta e estava fazendo isso para completar seu plano de ressureição.
logo depois voçê consegue ver a energia sombria se desfazendo.

A Academia está salva graças ao seu poder.

A partir de hoje, você é reconhecido como o “MERLIN”, o mago lendário.


Fim.
""")
}
menu()
