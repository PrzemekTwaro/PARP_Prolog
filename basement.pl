:- dynamic wrs_situation/1.
:- dynamic waffle_task/0.
:- dynamic first_wrs_interaction/0.
:- dynamic tobias_doesnt_know_password/0.
:- dynamic first_tobias_interaction/0.
:- dynamic waffle_task_done/0.
:- dynamic object_at/2.
:- multifile object_at/2.
:- dynamic talked_to/1.
:- dynamic rat_in_the_restroom/0.
:- dynamic rotten_milk_in_chest/0.
:- dynamic tobias_alive/0.
:- retractall(tobias_knows_passowrd), retractall(waffle_task), retractall(talked_to(_)).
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
tobias_doesnt_know_password.
first_tobias_interaction.
rat_in_the_restroom.
rotten_milk_in_chest.
tobias_alive.
holding(sugar).
%holding(rotten_milk).

%holding(bag_of_flour).
%waffle_task_done.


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
    write("The stufy air everywhere..."),nl,
    write("Thought of resignment coumes through your mind. Is it really worth it?"),nl,
    write("Maybe somewhere else exists a better place for me."),nl,
    write("You can go to the left_elevator if you want to change the floor."),nl,
    write("There is a wooden chest in the corner."),nl,
    write("Hint:"),nl,
    write("Type: open_chest").

open_chest() :-
    i_am_at(left_wing),
    rotten_milk_in_chest,
    !,
    write("There is a bottle of milk inside."),nl,
    write("It's not safe to take it."),nl,
    (waffle_task ->
        write("*We need that milk so we can make waffles...*"),nl
    ;   true
    ),
    write("Type:"),nl,
    write("1. take it"),nl,
    write("2. leave it"),nl,
    read(Answer),
    (   Answer = 1 ->
        assert(holding(rotten_milk)),
        retract(rotten_milk_in_chest),
        write("You took it."), nl
    ;   Answer = 2 ->
        write("Better not."), nl
    ;   true
    ).

open_chest() :-
    i_am_at(left_wing),
    write("it looks like its nothing here.").

describe(corridor_A):-
    write("Oh, that smell is killing you."),nl,
    write("You are next to a group of programmers."),nl,
    write("I guess you can try talking to them, maybe they know something.").


describe(corridor_B) :-
    write("You are in the corridor_B"),nl.


describe(corridor_C) :-
    write("You are in the corridor C"),nl,
    write("There is a bald_guy standing if front of restroom").


talk(bald_guy) :-
    i_am_at(corridor_C),
    \+ talked_to(bald_guy),       
    print_dialog("You: Is there a queue to the toilet?"), nl,
    print_dialog("bald_guy: Yeah I want to use it but there is a rat."), nl,
    assert(talked_to(bald_guy)).  

talk(bald_guy) :-
    i_am_at(corridor_C),
    talked_to(bald_guy),          
    !,                             
    (   \+ rat_in_the_restroom      
    ->  ( talked_to(rat)
        ->  print_dialog("bald_guy: I heard that you spoke to that rat. You sick weirdo."), nl,
            add_respect(2)
        ;   print_dialog("bald_guy: Thank you. I was always scared of rats."), nl,
            add_respect(5)
        )
    ;   print_dialog("bald_guy: The rat is still in the restroom!"), nl
    ),
    assert(talked_to(bald_guy_twice)).

talk(bald_guy) :-
    print_dialog("Once again, thank you.").






describe(wrs) :-
    first_wrs_interaction,
    !,
    print_dialog("wrs_girl: OH YOU ARE FINALLY HERE!!!"),nl,
    print_dialog("You: ?"),nl,
    print_dialog("wrs_girl: TODAY IS WAFFLE DAY! UNFORTUNALY NOONE THOUGHT ABOUT BRINGING THE INGRIDIENTS."),nl,
    print_dialog("wrs_girl: ....I am not even a part of it. Who do you think i am?"),nl, %wybory%
    print_dialog("wrs_girl: Just go already. We need milk, sugar and flour."),nl,
    add_money(20),nl,
    print_dialog("wrs_girl: Here! take that money and buy some sugar in the caffe. I dont know where the other ingridients are"),nl,
    print_dialog("*She has to be on some drugs*"),
    assertz(waffle_task),
    retract(first_wrs_interaction).

describe(wrs) :-
    write("You are in wrs"),nl,
    write("there is this wrs_girl."),nl.

talk(wrs_girl) :-
    i_am_at(wrs),
    holding(bag_of_flour),
    holding(sugar),
    holding(rotten_milk),
    print_dialog("wrs_girl: oh you managed to find them all."),nl,
    print_dialog("wrs_girl: now we can make some waffles."),nl,
    write("Hint:"),nl,
    write("Type: create_waffles").

create_waffles() :-
    i_am_at(wrs),
    retract(holding(bag_of_flour)),
    retract(holding(sugar)),
    retract(holding(rotten_milk)),
    assert(waffle_task_done),
    retract(waffle_task),
    print_dialog("wrs_girl: NICE!!!"),nl,
    print_dialog("wrs_girl: Now you can spread the information about our waffles."),nl,
    print_dialog("wrs_girl: Also take some for yourself"),nl,
    assert(holding(waffles)),
    add_respect(100).



talk(wrs_girl) :-
    i_am_at(wrs),
    waffle_task,
    print_dialog("wrs_girl: It looks like you haven't find all of ingridients yet."),nl,
    print_dialog("wrs_girl: you are missing: "),nl,
    (\+ holding(bag_of_flour)->
    print_dialog("wrs_girl: flour."),nl;true),
    (\+ holding(sugar)->
    print_dialog("wrs_girl: sugar."),nl;true),
    (\+ holding(rotten_milk)->
    print_dialog("wrs_girl: milk."),nl;true).

talk(wrs_girl) :-
    i_am_at(wrs),
    waffle_task_done,
    print_dialog("wrs_girl: Good job!!!"),nl,
    print_dialog("wrs_girl: tell everyone about our waffles.").


describe(lab_09) :-
    first_tobias_interaction,
    write("Entering this room you constantly hear the sound of buttons on a keybord"),nl,
    write("Everyone is writing code in total focus"),nl,
    write("There is one person who looks diffrent."),nl,
    write("ah... new guy. Poor man, seems that he doesnt know what to do."),nl,
    write("What was his name...? Tobias???"),
    !.

describe(lab_09) :-
    tobias_alive,
    !,
    write("You enter lab_09"),nl,
    write("Tobias is next to his computer.").

describe(lab_09) :-
    
    write("You enter lab_09"),nl,
    write("This time you dont see tobias."),nl.
   

talk(programmers):-
    i_am_at(corridor_A),
    waffle_task_done,
    !,
    print_dialog("You: There are waffles in wrs."),nl,
    print_dialog("Programmers: hmmmmm......").

talk(programmers):-
    i_am_at(corridor_A),
    print_dialog("You: Hey, I was wondering what you are you working on. Can you tell me something?"),nl,
    print_dialog("Programmers: ..."),nl,
    print_dialog("You: i see you are not really talkative."),nl,
    print_dialog("Programmers: ..."),nl,
    print_dialog("You: well...").




describe(chill_zone):-
    write("You are entering a room with plenty of people."),nl,
    write("You recognize cool_guy."),nl.

talk(cool_guy):-
    i_am_at(chill_zone),
    print_dialog("You: Yo, what's up?"),nl,
    respect(X),
    (X<50 ->
    print_dialog("cool_guy: What do you want?"),nl
    ;
    print_dialog("cool_guy: Yoooo man. Good."),nl),
    cool_guy_talk_options,nl,
    write("Pick one: "),nl,
    read(Y),nl,
    (   Y = 1 ->
    (
        print_dialog("You: Have you heard what Mariusz Zajac said about probability today???\nIt was so fascinating"), nl,
        print_dialog("You: I belive that everyone could gain a valueable knowledge from him."),nl,
        print_dialog("cool_guy: Man, the only thing i know is that probability of you being kicked out of this school is high"),nl,
        add_respect(-1)

    )
    ;   Y = 2 ->
    (
        print_dialog("When does the lecture start?"), nl,
        print_dialog(""),
        print_dialog("I dont know man. Probably tommorow.")
    )
    ;   Y = 3 ->(
        print_dialog("Do you know where i can find ingredients for waffles?"), nl,
        print_dialog(""),
        print_dialog("cool_guy: Yeah my friend has some flour."), nl,
        print_dialog("cool_guy: We were supposed to sniff it yesterday but we didn't so you can take it."),nl,
        print_dialog("cool_guy: He is on the first floor, corridor_D."),nl,
        print_dialog("You: thanks."),nl,
        print_dialog("cool_guy: No problem, also If i were you, i would keep few meters' distance from him.")
    );true
    ).


cool_guy_talk_options :-
    write("1. have you heard what Mariusz Zajac said about probability today??? It was so fascinating."), nl,
    write("2. When does the lecture start?"), nl,
    (   waffle_task ->
        write("3. Do you know where can i find ingredients for waffles?")
    ;   true).






talk(tobias):-
    i_am_at(lab_09),
    tobias_doesnt_know_password,
    first_tobias_interaction,
    print_dialog("You: Something wrong?"),nl,
    print_dialog("tobias: yeah i dont remember my password to the lab computer."),nl,
    print_dialog("You: ahhh thats bad. Dont you have that saved somewhere?"),nl,
    print_dialog("tobias: i had it written on a small piece of paper but i have lost it."),
    retract(first_tobias_interaction),
    !.

talk(tobias):-
    i_am_at(lab_09),
    tobias_doesnt_know_password,
    print_dialog("tobias: Did you find it?"),nl,
    print_dialog("tobias: Try!"),nl,
    print_dialog("Type password(without '.' on end): "),
    read_line_to_string(user_input, Password),
    try_log_in_to_tobias_computer(Password),
    !.


talk(tobias) :-
    i_am_at(lab_09),
    print_dialog("tobias: Oh my dear friend."), nl,
    print_dialog("tobias: How thankfull i am for your support."), nl,
    print_dialog("tobias: I am here anytime you need me."), nl,
    print_dialog("tobias: Remember if you need something just say."), nl,
    print_dialog("tobias: You rescued me."), nl,
    tobias_talking_options_without_w,
    handle_tobias_response_withou_w,
    print_dialog("tobias: I mean i am really glad that i crossed paths with you."),nl,
    print_dialog("tobias: Who knew what could happen if i didn't log in."),nl,
    print_dialog("tobias: i hope i will never have troubles like this."),nl,
    print_dialog("tobias: hah! Of corse i will not have any problems with a friend like you"),nl,
    tobias_talking_options_without_w,
    handle_tobias_response_withou_w,
    print_dialog("tobias: You are like a brother to me."),nl,
    print_dialog("tobias: about brothers, i hope mine will grow up and become like you."),nl,
    print_dialog("tobias: now he is just 10."),nl,
    print_dialog("tobias: not like my sister, she is 12"),nl,
    print_dialog("tobias: oh i have a funny story about her."),nl,
    tobias_talking_options,
    handle_tobias_response,
    print_dialog("You: i have to go..."),nl.

    

handle_tobias_response() :-
    read(Choice), nl,
    (  (Choice = 4, waffle_task_done) ->
        print_dialog("You: Hey i got you some waffles?"), nl,
        print_dialog("Tobias: oh, thank you."), nl,
        print_dialog("Tobias: you are the best."),nl,
        write("Tobias is no longer with us."),nl,
        retract(tobias_alive),
        !
    ;  Choice = 1 ->
        print_dialog("You: yeah"), nl
    ; Choice = 2 ->
        print_dialog("You: ok"), nl
    ; Choice = 3 ->
        print_dialog("You: nice"),nl
    ;
        print_dialog("Tobias: Dont you have anything to add?"),nl,
        print_dialog("Tobias: then i will continue... Where did i ended? hmm"),nl
    ).

tobias_talking_options_without_w():-
    write("1. Yeah"),nl,
    write("2. Ok"), nl,
    write("3. Nice"),nl.

handle_tobias_response_withou_w() :-
    read(Choice), nl,
    (  
    Choice = 1 ->
        print_dialog("You: yeah"), nl
    ; Choice = 2 ->
        print_dialog("You: ok"), nl
    ; Choice = 3 ->
        print_dialog("You: nice"),nl
    ;
        print_dialog("Tobias: Dont you have anything to add?"),nl,
        print_dialog("Tobias: then i will continue... Where did i ended? hmm"),nl
    ).

tobias_talking_options() :-
    write("1. Yeah"),nl,
    write("2. Ok"), nl,
    write("3. Nice"),nl,
    (waffle_task_done->
    write("4. 'give him waffles'"),nl
    ; true).

try_log_in_to_tobias_computer(Pass):-

    Pass=="1234ABC",
    write("You succesfully loged into Tobias' computer"),nl,
    write("Tobias: Wow!!! Thank you."),nl,
    retractall(tobias_doesnt_know_password),
    add_respect(30),nl,
    assert(tobias_knows_passowrd).


try_log_in_to_tobias_computer(_):-
    write("Wrong password").


describe(restroom) :-
    rat_in_the_restroom,
    write("You enter the restroom."), nl,
    write("There is a rat in the corner"), nl,
    (
        talked_to(mouse) ->
            write("Perhaps this is a friend of that mouse from the first floor. Maybe he also have something to sell"), nl,
            write("type: talk(rat)"), nl
        ;
            true
    ),
    write("type: kick(rat)."), nl.

describe(restroom) :-
    write("You enter the restroom").

kick(rat) :-
    retract(rat_in_the_restroom).

talk(rat) :-
    i_am_at(restroom),
    print_dialog("You: Hey i have some money and i was wondering if you..."),nl,
    print_dialog("squeak!!!!"),nl,
    print_dialog("Rat runes out of restroom. You hear the scream of the bald_guy."),
    assert(talked_to(rat)),
    kick(rat).

describe(right_wing) :-
    write("You are in right wing"),nl,
    write("*ahhh enering this dungeon, I recall the memories from the first semester*").



check(piece_of_paper) :-
    holding(piece_of_paper),
    !,
    write("'code is 1234ABC' is written on paper").      %zrobic_tak_aby_sie_przedmiot_pokazywal_po_podniesieniu%

check(_) :-
    write("You don't have that item").
