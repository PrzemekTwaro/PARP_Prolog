:-[common].
:-[elevators].
:-[ground_floor].

:-[basement].
:-[instructions].
:-[first_floor].
:-[floor_28].
:- retractall(i_am_at(_)).
respect(0).
money(200).




welcome :-
    nl,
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
    write("show_map -> to see the map of the current floor"),nl.

intro.

entry:-
    nl,
    write("-------------------- Welcome to PARP Adventure Game -------------------"),nl,
    write("-----------------------------------------------------------------------"),nl,
    write("At the end of the lecture you wake up in the lecture hall 133 on EiTI."),nl,
    write("Phone beep...beep."),nl,
    write("Friend: Hey dude check your phone."),nl,
    write("On outlook you see an email from dean that says:"),nl,
    write("\"Dear Student, due to recent activities at the university, we are forced to"),nl,
    write("EXPEL YOU from the university."),nl,
    write("*What the hell?*--> you think to yourself"),nl,
    write("YOU NEED TO FIND DEAN!!"),nl,
    get_single_char(_).
start :-
    welcome,
    entry,
    instructions,
    intro,
    write("---------------------------------------------------------------------"),nl,
    assert(i_am_at(corridor_B)),
    look.
