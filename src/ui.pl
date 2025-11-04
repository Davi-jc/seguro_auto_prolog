coletar_respostas :-
    perguntar(perfil, "Qual o seu perfil de motorista? (jovem/experiente) ", [jovem, experiente]),
    perguntar(veiculo, "Seu veiculo e novo ou antigo? (novo/antigo) ", [novo, antigo]),
    perguntar(uso, "Voce usa o carro para lazer, trabalho ou misto? ", [lazer, trabalho, misto]),
    perguntar(valor_veiculo, "Qual o valor do veiculo? (baixo/medio/alto) ", [baixo, medio, alto]),
    perguntar(regiao, "A regiao onde voce mora tem risco alto, medio ou baixo de furtos? ", [alto, medio, baixo]),
    perguntar(garagem, "O carro dorme em garagem? (sim/nao) ", [sim, nao]),
    perguntar(acidentes, "Ja se envolveu em acidentes? (sim/nao) ", [sim, nao]),
    perguntar(idade_motorista, "Voce e jovem (menor de 25) ou experiente (25+)? ", [jovem, experiente]).

perguntar(Fato, Pergunta, Opcoes) :-
    format("~w~n> ", [Pergunta]),
    read(Resposta),
    ( member(Resposta, Opcoes) ->
        asserta(fato(Fato, Resposta))
    ;
        format("Resposta invalida. Tente novamente.~n"),
        perguntar(Fato, Pergunta, Opcoes)
    ).
