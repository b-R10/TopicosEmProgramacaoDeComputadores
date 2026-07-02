% Interpretador simples de expressoes matematicas.
% Exemplo de uso:
% ?- interpretar((2 + 3) * (7 - 4), R).

% Ponto de entrada quando o arquivo e executado diretamente.
:- initialization(main).

main :-
	write('Digite uma expressao e finalize com ponto: '),
	read(Expr),
	interpretar(Expr, Resultado),
	write('Resultado: '),
	write(Resultado),
	nl.

% Caso base: quando a entrada ja e um numero, o resultado e o proprio numero.
interpretar(N, N) :-
	number(N),
	!.

% Regra geral: quebra a expressao em operador e dois operandos.
% Depois avalia recursivamente cada lado.
interpretar(Expr, Resultado) :-
	Expr =.. [Operador, Esquerda, Direita],
	interpretar(Esquerda, ValorEsquerda),
	interpretar(Direita, ValorDireita),
	operar(Operador, ValorEsquerda, ValorDireita, Resultado).

% Operacoes aceitas pelo interpretador.
operar(+, A, B, R) :- R is A + B.
operar(-, A, B, R) :- R is A - B.
operar(*, A, B, R) :- R is A * B.
operar(/, A, B, R) :- R is A / B.
