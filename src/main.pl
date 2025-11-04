:- ["kb.pl","rules.pl","ui.pl","explain.pl"].

start :-
    banner,
    menu.

banner :-
    format("~n=== Sistema Especialista - Seguro Auto Simples ===~n"),
    format("Desenvolvido por: Davi Jefferson Chiquetti e Marcus Andre Geacomo Demarchi~n~n").

menu :-
    format("1) Avaliar seguro~n2) Sair~n> "),
    read(Opt),
    ( Opt = 1 ->
        run_case,
        cleanup,
        menu
    ; Opt = 2 ->
        format("Saindo...~n")
    ; 
        format("Opcao invalida.~n"), 
        menu
    ).

run_case :-
    coletar_respostas,
    ( seguro(Tipo) ->
        explicar(Tipo),
        format("~n==> SEGURO RECOMENDADO: ~w~n", [Tipo])
    ;
        format("~nNao foi possivel determinar um tipo de seguro.~n")
    ),
    true.
