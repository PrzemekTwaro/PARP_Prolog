:- dynamic i_am_at/1.
:- dynamic current_floor/1.
:- dynamic holding/1.
:- dynamic at/2.

look :-
        i_am_at(Place),
        describe(Place),
        nl,
        notice_objects_at(Place),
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




draw_map(ground_floor):- %TODO%
        write("[left_elevator]                                  [WRS]                     [right_elevator]"),nl,nl,
        write("[left_wing]-----[ugly_corridor]-----[corridor_B]----[corridor_C]---[chill zone]---[right wing]"),nl,nl,
        write("                                 [lab 09]        [restroom]").

draw_map(basement):-
        write("[left_elevator]                  [WRS]                                         [right_elevator]"),nl,nl,
        write("[left_wing]-----[corridor_A]-----[corridor_B]----[corridor_C]---[chill zone]---[right wing]"),nl,nl,
        write("                                 [lab 09]        [restroom]").

draw_map(first_floor):-
        write("                [left_elevator]                  [man_toilet]                                 [right_elevator]"),nl,nl,
        write("[woman_toilet]--[left_wing]-----[corridor_A]-----[corridor_B]----[corridor_C]-----[right wing]--[woman_toilet]"),nl,nl,
        write("                                                 [dean_office]").
        
show_map() :-
        current_floor(X),
        draw_map(X).

take(X) :-
        holding(X),
        write('You''re already holding it!'),
        !, nl.

take(X) :-
        i_am_at(Place),
        at(X, Place),
        retract(at(X, Place)),
        assert(holding(X)),
        write('OK.'),
        !, nl.

take(_) :-
        write('I don''t see it here.'),
        nl.

notice_objects_at(Place) :-
        at(X, Place),
        write('There is a '), write(X), write(' here.'), nl,
        fail.

notice_objects_at(_).


drop(X) :-
        holding(X),
        i_am_at(Place),
        retract(holding(X)),
        assert(at(X, Place)),
        write('OK.'),
        !, nl.

drop(_) :-
        write('You aren''t holding it!'),
        nl.