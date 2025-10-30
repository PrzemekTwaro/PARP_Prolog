:- dynamic wrs_situation/1.
:- dynamic waffle_task/0.
:- dynamic first_wrs_interaction/0.
:- dynamic ted_doesnt_know_password/0.
:- dynamic first_ted_interaction/0.

floor(left_wing,basement).
floor(corridor_A,basement).
floor(corridor_B,basement).
floor(corridor_C,basement).
floor(wrs,basement).
floor(lab_09,basement).
floor(chill_zone,basement).
floor(right_wing,basement).
floor(restroom,basement).
floor(left_elevator, none).
floor(right_elevator, none).


draw_map(basement) :-
        write("[left_elevator]                  [WRS]                                         [right_elevator]"),nl,nl,
        write("[left_wing]-----[corridor_A]-----[corridor_B]----[corridor_C]---[chill zone]---[right wing]"),nl,nl,
        write("                                 [lab 09]        [restroom]").


first_wrs_interaction.
ted_doesnt_know_password.
first_ted_interaction.
:-retractall(waffle_task).

path(wrs,corridor_B).
path(corridor_B,lab_09).
path(left_wing,left_elevator).

path(left_wing,corridor_A).
path(corridor_A,corridor_B).
path(corridor_B,wrs).
path(lab_09,corridor_B).
path(corridor_B,corridor_C).
path(corridor_C,chill_zone).
path(chill_zone,corridor_C).
path(corridor_C,corridor_B).
path(corridor_A,left_wing).
path(corridor_C,restroom).
path(restroom,corridor_C).
path(corridor_B,corridor_A).
path(chill_zone,right_wing).
path(right_wing,chill_zone).
path(right_wing,right_elevator).






object_at(piece_of_paper,restroom).

describe(left_elevator) :-
    write("You are in elevator"),nl,
    write("You can go to the left_wing(basement), ground_floor or first_floor"),nl.

describe(left_wing) :-
    write("You are in left wing of the basement"),nl,
    write("The stufy air everywhere."),nl,
    write("Thought of resignment coumes throught your mind. Is it really worth it?"),nl,
    write("Maybe somewhere else exists better place for me."),nl,
    write("You can go to the elevator if you want to change floor."),nl.

describe(corridor_A):-
    write("oh that smell is killing you."),nl,
    write("You are next to the group of programists."),nl,
    write("I guess you can try talking to them, maybe they know something.").


describe(corridor_B) :-
    write("You are in the corridor_B").

describe(corridor_C) :-
    write("You are in the corridor C").

describe(wrs) :-
    first_wrs_interaction,
    print_dialog("W: OH YOU ARE FINALLY HERE!!!"),nl,
    print_dialog("You: ?"),nl,
    print_dialog("W: TODAY IS WAFFLE DAY! UNFORTUNALY NOONE THOUGHT ABAOUT BRINGING INGRIDIENTS."),nl,
    print_dialog("You: ....I am not even a part of it. Who do you think i am?"),nl, %wybory%
    print_dialog("W: Just go already. We need milk, sugar and flour."),nl,
    print_dialog("W: Here! take that money and buy some sugar in the caffe. I dont know where other ingridients are"),nl,
    assertz(waffle_task),
    retract(first_wrs_interaction).

describe(wrs) :-
    write("You are in wrs").

describe(lab_09) :-
    write("Entering this room you constantly hear the sound of buttons on keybord"),nl,
    write("Everyone is writing code in total focus"),nl,
    write("There is one person who looks diffrent."),nl,
    write("ah... new guy. Poor man, seems that he doesnt know what to do."),nl,
    write("What was his name...? Ted???").


talk(programists):-
    i_am_at(corridor_A),
    waffle_task,
    !,
    print_dialog("You: gofry..."),nl.

talk(programists):-
    i_am_at(corridor_A),
    print_dialog("You: Hey, i was wondering what you are you working on, can you tell me something?"),nl,
    print_dialog("Programists: ..."),nl,
    print_dialog("You: i see you are not really talkative."),nl,
    print_dialog("Programists: ..."),nl,
    print_dialog("You: well...").




describe(chill_zone):-
    write("You are entering room with plenty of people."),nl,
    write("You recognize Zed"),nl.

talk(zed):-
    i_am_at(chill_zone),
    print_dialog("You: Yo, what's up?"),nl,
    respect(X),
    (X<5 ->
    print_dialog("Zed: ah you"),nl
    ;
    print_dialog("Zed: Yoooo man."),nl),
    zed_talk_options,nl,
    choose(Y),nl,
    (   Y = 1 ->
    (
        print_dialog("Whats the weather?"), nl,
        wait_dialog(),
        print_dialog("its sunny outside.")
    )
    ;   Y = 2 ->
    (
        print_dialog("Problem?"), nl,
        wait_dialog(),
        print_dialog("wanna fight?")
    )
    ;   (
        print_dialog("Do you know where can i find ingredients for waffles?"), nl,
        wait_dialog(),
        print_dialog("yeah its in room 166"), nl
    )
    ).


wait_dialog() :-
    read_line_to_codes(user_input, _).

choose(X) :-
    write("Pick one: "),nl,
    read(X).




zed_talk_options :-
    write("1.Whats the weather?"), nl,
    write("2.Problem?"), nl,
    (   waffle_task ->
        write("3.Do you know where can i find ingredients for waffles?"), nl
    ;   true
    ),
    true.





talk(ted):-
    i_am_at(lab_09),
    ted_doesnt_know_password,
    first_ted_interaction,
    print_dialog("You: Something wrong?"),nl,
    print_dialog("Ted: yeah i dont remember my password to the lab comp."),nl,
    print_dialog("You: ahhh thats bad. Dont you have that saved somewhere?"),nl,
    print_dialog("Ted: i had it written on a small piece of paper but i have lost it."),
    retract(first_ted_interaction),
    !.

talk(ted):-
    i_am_at(lab_09),
    ted_doesnt_know_password,
    print_dialog("Ted: Did you find it?"),nl,
    print_dialog("Ted: Try!"),nl.

talk(ted):-
    i_am_at(lab_09),
    print_dialog("Ted: oh you my friend"),nl,
    print_dialog("Ted: oh you my friend"),nl,
    print_dialog("Ted: oh you my friend"),nl,
    print_dialog("Ted: oh you my friend"),nl.




describe(restroom) :-
    write("You had an urge. You enter the toilet."),nl.

describe(right_wing) :-
    write("You are in right wing"),nl.


check(piece_of_paper) :-
    holding(piece_of_paper),
    !,
    write("code is 123").

check(_) :-
    write("You don't have that item").
