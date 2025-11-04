:- dynamic fato/2.

fato(perfil, _).
fato(veiculo, _).
fato(uso, _).
fato(regiao, _).
fato(garagem, _).
fato(acidentes, _).
fato(idade_motorista, _).
fato(valor_veiculo, _).

cleanup :-
    retractall(fato(_, _)).
