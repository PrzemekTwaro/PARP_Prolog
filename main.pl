:-[common].
:-[elevators].
:-[ground_floor].

:-[basement].
:-[instructions].
:-[first_floor].
:-[floor_28].
:- retractall(i_am_at(_)), retractall(holding(_)).
respect(0).
money(200).




welcome :-
    nl,
    write("Reminder: Screenplay isn't based on any real situations."),nl,
    write("Please don't try copying any part of the game at PW"),nl.


instructions :-
    nl,
    write("Instructions:"),nl,
    write("go(place). -> go to place"), nl,
    write("take(object). -> to take an object to your inventory"),nl,
    write("look. -> to look around you "),nl,
    write("talk(person). -> to talk to a person"),nl,
    write("show_respect. -> to see how many respect points do you have"),nl,
    write("show_money. -> to see how much money do you have"),nl,
    write("show_map. -> to see the map of the current floor"),nl,
    write("inventory. -> to see the your current inventory"),nl,
    write("instructions. -> available instructions"),nl,
    write("check(object). -> investigate the object"),nl.

intro.

entry:-
    nl,
    write("-------------------- Welcome to PARP Adventure Game -------------------"),nl,
    write("-----------------------------------------------------------------------"),nl,
    write("At the end of the lecture you wake up in the lecture hall 133 on EiTI campus."),nl,
    write("Phone: beep...beep."),nl,
    write("You look at your phone."),nl,
    write("It's an email from the dean himself, saying:"),nl,nl,
    write("\"Dear Student,\ndue to your recent misconduct and lack of academic effort,"),nl,
    write("we are forced to EXPEL YOU from the university...\""),nl,nl,
    write("*What the hell? I may have blown up the toilet with a firecracker one time..."),nl,
    write(" but is it that much of a deal?* --> you think to yourself."),nl,nl,
    write("YOU NEED TO TALK TO THE DEAN!!!"),nl,
    get_single_char(_).
start :-
    welcome,
    entry,
    instructions,
    intro,
    write("---------------------------------------------------------------------"),nl,
    assert(i_am_at(lecture_133)),
    look.
