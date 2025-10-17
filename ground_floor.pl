/* Coatroom */

describe(coatroom) :-
    write("You stand in front of the coatroom."),nl,
    write("There is an ugly_corridor to your left."),nl,
    write("Your friend Jack is coming your way."), nl.

talk(jack) :-
    i_am_at(coatroom),
    print_dialog("You: Hi, how you doin?"), nl,
    print_dialog("Jack: I need coffe..."), nl.

/* Ugly corridor */

describe(ugly_corridor) :-
    write("You're in the ugly_corridor."),nl,
    write("*Damn. Being here makes me depressed...*"),nl,
    write("You see a group of first year students sweating about ARKO x86 kolos."),nl,
    write("There is a coatroom behind you, amplitron and a caffe down the hall."), nl,
    write("*Should I go there and find some happiness in food?*"), nl,
    write("*Or should I check out what's going on in amplitron?*"), nl.
    /* TODO: add elevator */

/* Caffe */

describe(caffe) :-
    write("You're in the caffe."),nl,
    write("Doors to the ugly_corridor are behind you."),nl,
    write("*Them prices are not bad...*"),nl,
    write("*I wonder for how long*"), nl,
    write("You see your friend Mark hungrily looking at the sandwiches."), nl.


talk(mark) :-
    i_am_at(caffe),
    print_dialog("You: What's up Mark?"), nl,
    print_dialog("Mark: Dude, I left my wallet at home and I'm starving. Can you get me a sandwitch? I will give you the money back... sometime... probably."), nl,
    print_dialog("You: Let me check my wallet..."), nl,
    show_money(),
    print_dialog("*The sandwitch is 12 zl..."), nl,
    money(X),
    ( X >= 12 ->
        print_dialog("*I don't want him to starve, I guess.*"), nl,
        spend_money(12),
        print_dialog("You: here you go. Here is your sandwitch."), nl,
        print_dialog("Mark: Dude, you're awsome. Thanks bro!"), nl,
        add_respect(5)
    ;
        print_dialog("You: Sorry, I can't afford it..."), nl,
        print_dialog("Mark: Seriously man!?"), nl,
        add_respect(-2)
    ).


/* Amplitron */

describe(amplitron) :-
    write("You're in amplitron."), nl,
    write("There is a door to ugly_corridor."), nl,
    write("People are chilling, listening to music."), nl.
    /* TODO */


/* Paths */

path(coatroom, ugly_corridor).
path(ugly_corridor, coatroom).


path(ugly_corridor, caffe).
path(caffe, ugly_corridor).

path(ugly_corridor, amplitron).
path(amplitron, ugly_corridor).