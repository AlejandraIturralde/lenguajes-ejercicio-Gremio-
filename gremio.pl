


personaje('Elara', 5, 100).
personaje('Kael', 3 ,80).
personaje('Rin', 3, 120).


mision(m1, 'Bosque de Sombras', 2, 50).
mision(m2, 'Cueva del Dragon', 5, 120).
mision(m3, 'Torre Arcana', 7, 200).


inventario('Elara', [espada, escudo, pocion]).
inventario('Kael', [arco, flechas]).
inventario('Rin', [varita, grimorio, pocion, amuleto]).


requiere(m2, escudo). 
requiere(m2, pocion).
requiere(m3, grimorio). 
requiere(m3, pocion).



personaje('Ale', 10, 75).
inventario('Ale', [escudo, hacha, pocion, 'Magic Wand']).
arma('Magic Wand', 65, magia_negra).
tiene('Ale', arma('Magic Wand', 65, magia_negra)).


xp_para_subir(NIvelActual, XP) :-
    XP is NIvelActual * 30.

vida_restante(VidaMax, Danio, Final) :-
    Final is VidaMax - Danio.


xp_acumulada(0, 0).
xp_acumulada(N, Total) :-
    N > 0,
    N1 is N - 1,
    xp_acumulada(N1, Prev),
    Total is Prev + (30* N).

dano_acumulado(0, 0).
dano_acumulado(N, Total) :-
    N > 0,
    N1 is N - 1,
    dano_acumulado(N1, Parcial),
    Total is Parcial + (10*N).

mismo_nivel(P1, P2) :-
    personaje(P1, N, _),
    personaje(P2, N, _),
    P1 \== P2.

es_balanceado(P) :-
    personaje(P, _, Vida),
    Vida =:= 100.

mas_fuerte(P1, P2) :-
    personaje(P1, N1, _),
    personaje(P2, N2, _),
    N1 > N2.

mismo_objeto(P1, P2, Obj) :-
    inventario(P1, L1),
    inventario(P2, L2),
    member(Obj, L1), member(Obj, L2).

