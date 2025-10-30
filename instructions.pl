:- dynamic i_am_at/1.
:- dynamic current_floor/1.
:- dynamic holding/1.
:- dynamic object_at/2.

look :-
        i_am_at(Place),
        describe(Place),
        nl,
        notice_objects_at(Place),
        nl.


go(There) :-
    i_am_at(Here),
    path(Here, There),
    floor(There, Floor),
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
        write("[left_elevator]                                                               [right_elevator]"),nl,nl,
        write("[coatroom]-----------------------------[ugly_corridor]-------------------------[cisco_academy]"),nl,nl,
        write("                                   [library]           [amplitron_club] [caffe]").

draw_map(basement):-
        write("[left_elevator]                  [WRS]                                         [right_elevator]"),nl,nl,
        write("[left_wing]-----[corridor_A]-----[corridor_B]----[corridor_C]---[chill zone]---[right wing]"),nl,nl,
        write("                                 [lab 09]        [restroom]").

draw_map(first_floor):-
        write("                [left_elevator]     [lecture_161]    [man_toilet]    [lecture_133]    [right_elevator]"),nl,nl,
        write("[woman_toilet]--[left_corridor]-----[corridor_D]-----[corridor_E]----[corridor_F]-----[right_corridor]--[woman_toilet]"),nl,nl,
        write("                                                     [dean_office]").

show_map() :-
        current_floor(X),
        draw_map(X).

take(X) :-
        holding(X),
        write("You're already holding it!"),
        !, nl.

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