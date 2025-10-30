:- multifile describe/1.
:- multifile path/2.
:- multifile talk/1.
:- multifile draw_map/1.
:- multifile floor/2.

:-[respect].
:-[money].
:-[instructions].

print_dialog(X) :-
    write(X), nl,
    get_single_char(_).
