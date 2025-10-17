:- dynamic respect/1.

respect(0).

show_respect :-
    respect(X),
    write('You have '),
    write(X),
    write(' respect points'),
    nl.

add_respect(R) :-
    respect(X),
    retract(respect(X)),
    B is X + R,
    assert(respect(B)),
    write('You have '),
    ( R > 0 ->
        write('gained '),
        write(R)
    ;
        write('lost '),
        Rmin is 0 - R,
        write(Rmin)
    ),
    write(' respect points!'),
    nl.
