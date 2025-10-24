:- dynamic wrs_situation/1.
:- dynamic waffle_task/0.


draw_map(basement):-
        write("                                           [WRS]"),nl,nl,
        write("[left_wing]-----[desks with computers]-----[corridor]----[middle]---[chill zone]---[right wing]"),nl,nl,
        write("                                           [lab 09]     [restroom]").


path(left_wing,left_elevator).
path(left_elevator,left_wing).
 

path(left_wing,desks).
path(desks,left_wing). 

path(desks,corridor).
path(corridor,desks).

path(corridor,wrs).
path(corridor, lab_09).
path(corridor,middle).



path(middle,restroom).

path(chill_zone,middle).

path(chill_zone,right_wing).


path(right_elevator,right_wing).

describe(left_elevator) :-
    write("You are in elevator"),nl,
    write("You can go to the left_wing(basement), ground_floor or first_floor"),nl.

describe(left_wing) :-
    write("You are in left wing of the basement"),nl,
    write("The stufy air everywhere."),nl,
    write("Thought of resignment coumes throught your mind. Is it really worth it?"),nl,
    write("Maybe somewhere else exists better place for me."),nl,
    write("You can go to the elevator if you want to change floor."),nl,
    write("Further there is a room with plenty desks where you can work."),nl.



describe(corridor) :-
    write("You are in the corridor").

describe(wrs) :-
    print_dialog("W: OH YOU ARE FINALLY HERE!!!"),nl,
    print_dialog("You: ?"),nl,
    print_dialog("W: TODAY IS A WAFFLE DAY! UNFORTUNALY NOONE THOUGHT ABAOUT BRINGING INGRIDIENTS."),nl,
    print_dialog("You: ....I am not even a part of it. Who do you think i am?"),nl, %wybory%
    print_dialog("W: Just go already. We need milk, sugar and flour."),nl,
    print_dialog("W: Here! take that money and buy some sugar in the caffe. I dont know where other ingridients are").



describe(lab_09) :-
    write("Entering this room you constantly hear the sound of buttons on keybord"),nl,
    write("Everyone is writing code in total focus"),nl,
    write("There is one person who looks diffrent."),nl,
    write("ah... new guy. Poor man, seems that he doesnt know what to do."),nl,
    write("What was his name...? Ted???").


describe(desks):-
    write("You are next to desks"),nl,
    write("oh that smell is killing you."),nl,
    write("You are next to the group of programists."),nl,
    write("I guess you can try talking to them, maybe they know something.").

talk(programists):-
    i_am_at(desks),
    print_dialog("You: Hey, i was wondering what you are you working on, can you tell me something?"),nl,
    print_dialog("Programists: ..."),nl,
    print_dialog("You: i see you are not really talkative."),nl,
    print_dialog("Programists: ..."),nl,
    print_dialog("You: well...").

talk(programists):-
    waffle_task.


describe(chill_zone):-
    write("You are entering room with plenty of people."),nl,
    write("You recognize Zed"),nl.

talk(zed):-
    print_dialog("You: Yo, what's up?"),nl,
    respect(X),
    (X<5 ->
    print_dialog("Zed: ah you"),nl
    ;
    print_dialog("Zed: Yoooo man."),nl),
    zed_talk_options,nl,
    choose(Y),nl,
    (Y=1 ->
    print_dialog("its sunny outside.")
    ;
    print_dialog("wanna fight?")).


choose(X) :-
    write("Pick one: "),
    read(X).


zed_talk_options:-
    write("(1.Whats the weather?)"),nl,
    write("(2.Problem?)").






