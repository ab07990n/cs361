
% CS 361 - Prolog Code from Lecture Slides


% 1. Facts & Basic Queries (likes.pl) 
likes(john, mary).
likes(mary, sue).
likes(mary, tom).

% 2. Family Relations (Parent & Grandparent)
p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).

g(X, Y) :- p(X, Z), p(Z, Y).

% 3. Languages & Unification / Backtracking 
speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

talkswith(Person1, Person2) :-
    speaks(Person1, L),
    speaks(Person2, L),
    Person1 \= Person2.

% 4. Explicit & Recursive Arithmetic Definitions 
f(0, 1).
f(X, 5) :- X > 0.

double_val(X, Y) :- Y is 2 * X.

factorial(0, 1).
factorial(N, Result) :-
    N > 0,
    M is N - 1,
    factorial(M, SubResult),
    Result is N * SubResult.

fib(0, 1).
fib(1, 1).
fib(N, R) :-
    N > 1,
    N1 is N - 1,
    N2 is N - 2,
    fib(N1, R1),
    fib(N2, R2),
    R is R1 + R2.

% 5. Lists & Bubble Sort 
my_member(X, [X|_]).
my_member(X, [_|T]) :- my_member(X, T).

my_append([], X, X).
my_append([H|T], Y, [H|Z]) :- my_append(T, Y, Z).

bsort(L, S) :-
    my_append(U, [A, B|V], L),
    B < A,
    !,
    my_append(U, [B, A|V], M),
    bsort(M, S).
bsort(L, L).

% 6. Cut (!) Example
f_cut(0, 1) :- !.
f_cut(X, 5) :- X > 0, !.