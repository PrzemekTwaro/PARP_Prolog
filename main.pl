:- dynamic i_am_at/1.
:- dynamic aktualne_pietro/1.

i_am_at(lecture_131).
aktualne_pietro(piwnica).     


:-[instructions].
:-[places].
:-[interactions].

welcome :-
    write("Reminder: Screenplay isn't based on any real situations."),nl,
    write("Please don't try copying any part of the game at PW"),nl.


instructions :-
    nl,
    write("Instructions:"),nl,
    write("n. e. w. s. -- to move to the north, east, west, south"), nl,
    write("take Object. -- to take an object to your inventory"),nl,
    write("look. -- "),nl,
    write("interact(character). -- "),nl,
    write("mapa. -- aby wyjac telefon z kieszeni i sprawdzic rozklad sal na aktualnym pietrze").


start :-
    welcome,
    instructions.