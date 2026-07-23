:- module(_, _, [classic, assertions, regtypes]).

:- doc(title, "Segunda práctica").
:- doc(author, "Haoyu Dai").
:- doc(module, "Implementación de grafos y suma de grado G sin soluciones duplicadas.").

author_data('Dai', '', 'Haoyu', '').

:- dynamic edge/2.

:- pred save_graph(G) # "Borra el grafo anterior y guarda el nuevo.".
save_graph(G) :-
    retractall(edge(_, _)),
    assert_edges(G).

assert_edges([]).
assert_edges([edge(A, B) | T]) :-
    assertz(edge(A, B)),
    assert_edges(T).

:- pred triptych/0 # "Éxito si el grafo es conexo, sin ciclos, y solo un nodo tiene grado > 2.".
triptych :-
    all_nodes(Nodes),
    length(Nodes, V),
    V > 0,
    TargetE is V - 1,
    all_edges(AllE),
    sublist(TreeE, AllE, TargetE),
    is_spanning_tree(TreeE, Nodes),
    is_triptych_tree(TreeE, Nodes),
    !.

all_nodes(Nodes) :-
    setof(N, M^(edge(N, M) ; edge(M, N)), Nodes), !.
all_nodes([]).

all_edges(Edges) :-
    findall(E, edge_norm(E), RawEdges),
    sort(RawEdges, Edges).

edge_norm(E) :-
    (edge(A, B) ; edge(B, A)),
    (A @< B -> E = edge(A, B) ; E = edge(B, A)).

sublist([], _, 0).
sublist([H|T], [H|Rest], N) :-
    N > 0,
    N1 is N - 1,
    sublist(T, Rest, N1).
sublist(Sub, [_|Rest], N) :-
    N > 0,
    sublist(Sub, Rest, N).

is_spanning_tree(TreeE, Nodes) :-
    findall(N, (member(edge(A, B), TreeE), (N = A ; N = B)), AllEps),
    sort(AllEps, Touched),
    Touched == Nodes.

is_triptych_tree(TreeE, Nodes) :-
    findall(N, (member(edge(A, B), TreeE), (N = A ; N = B)), AllEps),
    check_degrees(Nodes, AllEps, 0).

check_degrees([], _, _).
check_degrees([N|Ns], Eps, Gt2) :-
    count_occ(N, Eps, Cnt),
    ( Cnt > 2 -> Gt2_Next is Gt2 + 1 ; Gt2_Next = Gt2 ),
    Gt2_Next =< 1,
    check_degrees(Ns, Eps, Gt2_Next).

count_occ(_, [], 0).
count_occ(X, [X|T], N) :- !, count_occ(X, T, N1), N is N1 + 1.
count_occ(X, [_|T], N) :- count_occ(X, T, N).

:- pred pow_list(I, G, Ps) # "Genera potencias de G <= I en orden descendente.".
pow_list(I, G, Ps) :-
    I >= 1, G >= 1,
    ( G =:= 1 -> Ps = [1]
    ; build_pow(I, G, 1, [], Ps)
    ).

build_pow(I, G, Curr, Acc, Ps) :-
    Curr =< I, !,
    Next is Curr * G,
    build_pow(I, G, Next, [Curr|Acc], Ps).
build_pow(_, _, _, Acc, Acc).

:- pred summ_g(I, G, S) # "Genera sumaciones con términos en orden descendente sin duplicados.".
summ_g(I, G, S) :-
    pow_list(I, G, Ps),
    find_summ(I, Ps, S).

find_summ(0, _, []).
find_summ(I, [P|Ps], [P|S]) :-
    I > 0, 
    I >= P,
    I1 is I - P,
    find_summ(I1, [P|Ps], S).
find_summ(I, [_|Ps], S) :-
    I > 0,
    find_summ(I, Ps, S).

:- dynamic memo_n_summ/3.

:- pred n_summ(I, G, NSumm) # "Cálculo eficiente del número de sumaciones.".
n_summ(I, G, NSumm) :-
    pow_list(I, G, Ps),
    retractall(memo_n_summ(_, _, _)),
    count_summ(I, Ps, NSumm).

count_summ(0, _, 1) :- !.
count_summ(_, [], 0) :- !.
count_summ(I, [P|Ps], N) :-
    I < P, !,
    count_summ(I, Ps, N).
count_summ(I, [P|_], N) :-
    memo_n_summ(I, P, CachedN), !,
    N = CachedN.
count_summ(I, [P|Ps], N) :-
    I1 is I - P,
    count_summ(I1, [P|Ps], N1),
    count_summ(I, Ps, N2),
    N is N1 + N2,
    asserta(memo_n_summ(I, P, N)).

:- test save_graph([edge(g,d), edge(b,f), edge(c,f), edge(f,g), edge(g,e)]) + not_fails.
:- test pow_list(7, 2, [4,2,1]).
:- test n_summ(7, 2, 6).
:- test n_summ(1325, 5, 3376134587).
:- test triptych + fails. 
:- test summ_g(7, 2, S) : (S = [4,2,1]) + example. 
:- test n_summ(700, 7, 1003). 
