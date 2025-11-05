seguro(premium) :-
    fato(valor_veiculo, alto);
    fato(acidentes, sim);
    fato(idade_motorista, jovem).

seguro(premium) :-
    fato(regiao, alto).

seguro(premium) :-
    fato(veiculo, novo),
    fato(valor_veiculo, alto),
    fato(garagem, nao).

seguro(intermediario) :-
    fato(valor_veiculo, medio),
    fato(uso, misto),
    fato(garagem, sim).

seguro(intermediario) :-
    fato(veiculo, novo),
    fato(uso, trabalho).

seguro(intermediario) :-
    fato(regiao, medio).

seguro(basico) :-
    fato(valor_veiculo, baixo),
    fato(uso, lazer),
    fato(garagem, sim),
    fato(acidentes, nao).

seguro(basico) :-
    fato(veiculo, antigo),
    fato(idade_motorista, experiente).
