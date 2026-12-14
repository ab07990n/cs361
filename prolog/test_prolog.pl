% CS 361 - Prolog Test Suite
% Run with: swipl -g run_tests -t halt test_prolog.pl


:- consult('slides_prolog.pl').

assert_test(Name, Goal) :-
    (   call(Goal)
    ->  format('[PASS] ~w~n', [Name])
    ;   format('[FAIL] ~w~n', [Name]),
        fail
    ).

run_tests :-
    writeln('CS 361 PROLOG TESTS'),

    % 1. Facts, variable queries, and closed-world assumption
    assert_test('likes(john, mary) succeeds', likes(john, mary)),
    assert_test('likes(mary, X) finds [sue, tom]',
        (findall(X, likes(mary, X), L1), L1 == [sue, tom])),
    assert_test('likes(john, sue) fails under closed-world assumption',
        \+ likes(john, sue)),

    % 2. Family relations (grandparent rule)
    assert_test('g(victoria, george5) is true', g(victoria, george5)),
    assert_test('g(victoria, X) finds [george5]',
        (findall(X, g(victoria, X), G1), G1 == [george5])),
    assert_test('g(george5, elizabeth2) is true', g(george5, elizabeth2)),
    assert_test('g(victoria, elizabeth2) is false', \+ g(victoria, elizabeth2)),

    % 3. Unification & backtracking (talkswith/2)
    assert_test('talkswith(bob, mary) is true', talkswith(bob, mary)),
    assert_test('talkswith(bob, allen) is false', \+ talkswith(bob, allen)),
    assert_test('talkswith(Who, allen) finds [mary] (no self-match)',
        (findall(Who, talkswith(Who, allen), W1), W1 == [mary])),

    % 4. Explicit & recursive arithmetic functions
    assert_test('f(0, 1) boundary case', f(0, 1)),
    assert_test('f(7, 5) positive case', f(7, 5)),
    assert_test('f(-2, _) fails for negative input', \+ f(-2, _)),
    assert_test('double_val(6, 12)', double_val(6, 12)),
    assert_test('factorial(0, 1) base case', factorial(0, 1)),
    assert_test('factorial(4, 24)', factorial(4, 24)),
    assert_test('factorial(5, 120)', factorial(5, 120)),
    assert_test('fib(0, 1) base case', fib(0, 1)),
    assert_test('fib(1, 1) base case', fib(1, 1)),
    assert_test('fib(5, 8) recursive case', fib(5, 8)),

    % 5. List operations & bubble sort
    assert_test('my_member(b, [a,b,c]) succeeds', my_member(b, [a, b, c])),
    assert_test('my_member(z, [a,b,c]) fails', \+ my_member(z, [a, b, c])),
    assert_test('my_member(_, []) fails on empty list', \+ my_member(_, [])),
    assert_test('my_append([english, russian], [spanish], L)',
        my_append([english, russian], [spanish], [english, russian, spanish])),
    assert_test('my_append([], [1,2], [1,2]) empty prefix',
        my_append([], [1, 2], [1, 2])),
    assert_test('bsort([5, 2, 3, 1], [1, 2, 3, 5])',
        bsort([5, 2, 3, 1], [1, 2, 3, 5])),
    assert_test('bsort([], []) empty list edge case', bsort([], [])),
    assert_test('bsort([1, 2, 3], [1, 2, 3]) already sorted',
        bsort([1, 2, 3], [1, 2, 3])),
    assert_test('bsort([3, 1, 3, 2], [1, 2, 3, 3]) with duplicates',
        bsort([3, 1, 3, 2], [1, 2, 3, 3])),

    % 6. Cut (!) behavior
    assert_test('f_cut(0, 1) succeeds', f_cut(0, 1)),
    assert_test('f_cut(10, 5) succeeds', f_cut(10, 5)),
    assert_test('f_cut(0, 5) fails cleanly', \+ f_cut(0, 5)),

    % 7. Trace demonstration (matching slide trace(factorial/2))
    writeln('-------------------------------------------'),
    writeln('Trace Output: factorial(4, X)'),
    writeln('-------------------------------------------'),
    trace(factorial/2),
    factorial(4, Fact4),
    notrace,
    format('Result: factorial(4, ~w)~n', [Fact4]),
    writeln('==========================================='),
    writeln('ALL PROLOG TESTS PASSED'),
    writeln('===========================================').