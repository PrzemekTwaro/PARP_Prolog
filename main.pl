:-[common].
:-[elevator].
:-[ground_floor].

:-[basement].
:-[instructions].
:-[first_floor].
:-[floor_28].
:-retractall(waffle_task), retractall(i_am_at(_)),retractall(current_floor(_)).
respect(0).
money(200).




welcome :-
    write("Reminder: Screenplay isn't based on any real situations."),nl,
    write("Please don't try copying any part of the game at PW"),nl.


instructions :-
    nl,
    write("Instructions:"),nl,
    write("go(place) -> go to place"), nl,
    write("take(object) -> to take an object to your inventory"),nl,
    write("look -> to look around you "),nl,
    write("talk(person) -> to talk to a person"),nl,
    write("show_respect -> to see how many respect points do you have"),nl,
    write("show_money -> to see how much money do you have"),nl,
    write("show_map -> to see the map of the current floor (not implemented yet)"),nl. %TODO aktualizacja komend%

intro.

start :-
    welcome,
    instructions,
    intro,
    write("---------------------------------------------------------------------"),nl,
    assert(i_am_at(left_wing)),
    assert(current_floor(basement)),
    look.
