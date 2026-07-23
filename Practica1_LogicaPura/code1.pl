:- module(_, _, [pure, assertions, regtypes]).
:- doc(title, "Autómatas Celulares Reversibles").
:- doc(author, "Haoyu Dai").
:- doc(module, "Implementación de autómatas celulares basada en programación lógica pura y aritmética de Peano. Este módulo permite simular la evolución de estados y descubrir conjuntos de reglas.").
author_data('Dai', '', 'Haoyu', '').

:- pred color(C) # "C es un color válido (o para blanco, x para negro).".
color(o).
color(x).

:- pred rule(A, B, C, Rules, Result) # "Determina el color resultante de una célula B con vecinos A y C según el término de reglas Rules.".
rule(o, o, o, _, o).
rule(x, o, o, r(A,_,_,_,_,_,_), A) :- color(A).
rule(o, x, o, r(_,B,_,_,_,_,_), B) :- color(B).
rule(o, o, x, r(_,_,C,_,_,_,_), C) :- color(C).
rule(x, o, x, r(_,_,_,D,_,_,_), D) :- color(D).
rule(x, x, o, r(_,_,_,_,E,_,_), E) :- color(E).
rule(o, x, x, r(_,_,_,_,_,F,_), F) :- color(F).
rule(x, x, x, r(_,_,_,_,_,_,G), G) :- color(G).

:- pred es_estado(L) # "Verifica que la lista represente un estado válido que empieza y termina en blanco (o).".
es_estado([o|T]) :- termina_o(T).
termina_o([o]).
termina_o([_|T]) :- termina_o(T).

:- pred evolve_list(In, Rules, Out) # "Predicado auxiliar para procesar la evolución de la lista de células.".
evolve_list([A, B, C | Rest], Rules, [Nueva | Cola]) :-
    rule(A, B, C, Rules, Nueva),
    evolve_list([B, C | Rest], Rules, Cola).
evolve_list([A, B], Rules, [Nueva1, Nueva2]) :-
    rule(A, B, o, Rules, Nueva1),
    rule(B, o, o, Rules, Nueva2).

:- pred cells(In, Rules, Out) # "Calcula el estado resultante Out (un paso de evolución) a partir de In y Rules.".
cells(In, Rules, Out) :-
    evolve_list([o, o | In], Rules, Out),
    es_estado(In).

:- pred evol(N, Rules, Cells) # "Aplica N pasos de evolución (aritmética de Peano) empezando desde el estado [o,x,o].".
evol(0, _, [o, x, o]).
evol(s(N), Rules, Cells) :-
    evol(N, Rules, Prev),
    cells(Prev, Rules, Cells).

:- pred steps(Cells, N) # "Relaciona la longitud de un estado con el número de pasos N necesarios para generarlo.".
steps([_, _, _], 0).
steps([_, _ | T], s(N)) :-
    steps(T, N).

:- pred ruleset(RuleSet, Cells) # "Identifica el conjunto de reglas que genera el estado Cells partiendo de la configuración inicial.".
ruleset(RuleSet, Cells) :-
    steps(Cells, N),
    evol(N, RuleSet, Cells).
	
	
	
:- test cells(In, Rules, Out) : (In = [o,x,o], Rules = r(x,x,x,o,o,x,o)) => (Out = [o,x,x,x,o]).
:- test cells([x,o,x], r(x,x,x,o,o,x,o), _) + fails.
:- test evol(s(0), r(x,x,x,o,o,x,o), [o,x,x,x,o]).
:- test ruleset(RuleSet, [o,x,x,o,o,x,o,o,o,o,x,o,o,x,o]) => (RuleSet = r(x,x,x,o,o,x,o)).
