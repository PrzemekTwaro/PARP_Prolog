:- dynamic i_am_at/1.
:- dynamic holding/1.
:- dynamic object_at/2.
:- multifile object_at/2.

look :-
        i_am_at(Place),
        describe(Place),
        nl,
        notice_objects_at(Place),
        nl.

can_enter(deans_office) :-
    respect(X),
    X >= 100,
    !.
can_enter(deans_office) :-
    write("The secretary stops you."), nl,
    write("You need at least 100 respect points to enter the dean's office."), nl,!,
    fail.


can_enter(_).

go(There) :-
    i_am_at(Here),
    path(Here, There),
    can_enter(There),
    retract(i_am_at(Here)),
    assert(i_am_at(There)),
    !, look.

go(_) :-
    write("You can't go there.").

talk() :-
    write("Who do you want to talk to?"), nl.

show_map() :-
        i_am_at(P),
        floor(P, F),
        draw_map(F),
        !.

show_map() :-
        write("No map available for this floor!"),
        !.

inventory() :-
    findall(Item, holding(Item), Items),
    (   Items = [] ->
        write("You are not carrying anything."), nl
    ;   write("You are carrying:"), nl,
        print_inventory(Items)
    ).

print_inventory([]).

print_inventory([H|T]) :-
    write("- "), write(H), nl,
    print_inventory(T).

take(X) :-
        holding(X),
        write("You're already holding it!"),
        !, nl.

take(piece_of_paper) :-
        i_am_at(Place),
        object_at(piece_of_paper, Place),
        retract(object_at(piece_of_paper, Place)),
        assert(holding(piece_of_paper)),
        write("You took a piece_of_paper. There is written:"),nl,
        write("code is 1234ABC"),nl,
        !.
take(X) :-
        i_am_at(Place),
        object_at(X, Place),
        retract(object_at(X, Place)),
        assert(holding(X)),
        write("OK."),
        !, nl.

take(_) :-
        write("I don't see it here."),
        nl.

notice_objects_at(Place) :-
        object_at(X, Place),
        write("There is a "), write(X), write(" here."), nl,
        fail.

notice_objects_at(_).


drop(X) :-
        holding(X),
        i_am_at(Place),
        retract(holding(X)),
        assert(object_at(X, Place)),
        write("OK."),
        !, nl.

drop(_) :-
        write("You aren't holding it!"),
        nl.