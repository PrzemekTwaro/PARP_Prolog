
look :-
        i_am_at(Place),
        describe(Place),
        nl.

go(Direction) :-
        i_am_at(Here),
        path(Here, Direction, There),
        retract(i_am_at(Here)),
        assert(i_am_at(There)),
        !, look.

go(_) :-
        write('You can''t go that way.').

n :- go(n).

s :- go(s).

e :- go(e).

w :- go(w).
