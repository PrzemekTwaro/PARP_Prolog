:- dynamic money/1.

money(20).

show_money :-
    money(X),
    write('You have '),
    write(X),
    write(' zl.'),
    nl.

spend_money(R) :-
    money(X),
    B is X - R,
    ( B < 0 ->
        write("You don't have enough money!"), nl, fail
        ;
        retract(money(X)),
        assert(money(B)),
        write('You have spent '),
        write(R),
        write(' zl'),
        nl
    ).
