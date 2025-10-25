:- dynamic i_am_at/1.
:- dynamic current_floor/1.


look :-
    i_am_at(Place),
    describe(Place),
    nl.


go(There) :-
    i_am_at(Here),
    path(Here, There),
    flor(There, Floor),
    retract(i_am_at(Here)),
    assert(i_am_at(There)),
    retract(current_floor(_)),
    assert(current_floor(Floor)),
    !, look.

go(_) :-
    write("You can't go there.").

talk() :-
    write("Who do you want to talk to?"), nl.


show_map() :-
        current_floor(X),
        draw_map(X).



