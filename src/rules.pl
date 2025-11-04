seguro(basico) :-
    fato(valor_veiculo, baixo),
    fato(uso, lazer),
    fato(garagem, sim),
    fato(acidentes, nao).

seguro(intermediario) :-
    fato(valor_veiculo, medio),
    fato(uso, misto),
    fato(garagem, sim).

seguro(premium) :-
    fato(valor_veiculo, alto);
    fato(acidentes, sim);
    fato(idade_motorista, jovem).

seguro(premium) :-
    fato(regiao, risco_alto).

seguro(basico) :-
    fato(veiculo, antigo),
    fato(idade_motorista, experiente).

seguro(intermediario) :-
    fato(veiculo, novo),
    fato(uso, trabalho).

seguro(premium) :-
    fato(veiculo, novo),
    fato(valor_veiculo, alto),
    fato(garagem, nao).

seguro(intermediario) :-
    fato(regiao, risco_medio).
