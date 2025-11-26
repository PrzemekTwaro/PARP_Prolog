:- dynamic sandwitch_price/1.
:- dynamic library_price/1.
/* talked_to is used to mark thet there is no further dialog available for the given person*/
:- dynamic talked_to/1.
:- dynamic money_taken/0.
:- dynamic cleaning_lady_helped/0.


draw_map(ground_floor) :-
    write("                    [caffe] [amplitron_club]     [nice_mens_toilet] [library]"), nl,nl,
    write("[left_elevator]                                                                     [right_elevator]"),nl,nl,
    write("[cisco_academy]--------------------------------[ugly_corridor]----------------------------[coatroom]"),nl,nl.


/* Coatroom */

floor(coatroom, ground_floor).

describe(coatroom) :-
    write("You stand in front of the coatroom."), nl,
    write("There is an ugly_corridor to your left."), nl,
    write("You can go to the right_elevator from here."), nl,
    write("It shows it's on the 28th floor... *Hmmm... weird...*"), nl,
    write("Your friend Jack is coming your way."), nl.

talk(jack) :-
    i_am_at(coatroom),
    print_dialog("You: Hi, how you doin?"), nl,
    print_dialog("Jack: I need coffe..."), nl.


/* Ugly corridor */

floor(ugly_corridor, ground_floor).

describe(ugly_corridor) :-
    write("You're in the ugly_corridor."), nl,
    write("It ends with a coatroom on one side, and with a cisco_academy on the other side."), nl,
    write("You can go to the library from here."), nl,
    write("There is a nice_mens_toilet next to the library."), nl,
    write("You see a group of first year students sweating about ARKO x86 kolos."), nl,
    write("*Damn. Being here makes me depressed...*"), nl,
    write("There is the amplitron_club and the new caffe down the hall."), nl,
    write("*Should I get some food?*"), nl.


/* Caffe */

floor(caffe, ground_floor).

describe(caffe) :-
    write("You're in the caffe."), nl,
    write("Doors to the ugly_corridor are behind you."), nl,
    write("*Them prices are not bad...*"), nl,
    write("*I wonder for how long*"), nl,
    write("You see your friend Mark hungrily looking at the sandwiches."), nl,
    write("The cashier behind the counter is looking at you."), nl.

sandwitch_price(10).

talk(mark) :-
    i_am_at(caffe),
    talked_to(mark),
    print_dialog("Mark: Hi!"),
    !.

talk(mark) :-
    i_am_at(caffe),
    print_dialog("You: What's up Mark?"), nl,
    print_dialog("Mark: Dude, I left my wallet at home and I'm starving. Can you get me a sandwitch? I will give you the money back... sometime... probably."), nl,
    print_dialog("You: Let me check my wallet..."), nl,
    show_money(),
    sandwitch_price(S),
    string_concat("The sandwitch is ", S, Part1),
    string_concat(Part1, " zl...", Final),
    print_dialog(Final), nl,
    money(X),
    write("1. Buy Mark the sandwitch"), nl,
    write("2. Don't buy him a sandwitch"), nl,
    read(Choice), nl,
    ( X >= S, Choice = 1 ->
        print_dialog("*I don't want him to starve, I guess.*"), nl,
        spend_money(S),
        print_dialog("You: There you go. Here is your sandwitch."), nl,
        print_dialog("Mark: Dude, you're awesome. Thanks bro!"), nl,
        add_respect(10), nl,
        assert(talked_to(mark))
    ;
        print_dialog("You: Sorry, I can't afford it..."), nl,
        print_dialog("Mark: Seriously man!?"), nl,
        add_respect(-2), nl
    ).

hotdog_price(7).
sugar_price(5).

talk(cashier) :-
    i_am_at(caffe),
    print_dialog("Cashier: What would you like to buy?"), nl,
    sandwitch_price(Sand_price),
    hotdog_price(Hot_price),
    sugar_price(Sug_price),
    string_concat("1. Sandwitch (", Sand_price, Part1_Sand),
    string_concat(Part1_Sand, " zl)", Sandwitch),
    string_concat("2. Hotdog (", Hot_price, Part1_Hot),
    string_concat(Part1_Hot, " zl)", Hotdog),
    string_concat("3. Sugar (", Sug_price, Part1_Sug),
    string_concat(Part1_Sug, " zl)", Sugar),
    write(Sandwitch), nl,
    write(Hotdog), nl,
    write(Sugar), nl,
    read(Choice), nl,
    ( Choice = 1 ->
        print_dialog("Cashier: Here you go."), nl,
        spend_money(Sand_price),
        assert(holding(sandwitch))
    ; Choice = 2 ->
        print_dialog("Cashier: Here you go."), nl,
        spend_money(Hot_price),
        assert(holding(hotdog))
    ; Choice = 3 ->
        print_dialog("Cashier: Here you go."), nl,
        spend_money(Sug_price),
        assert(holding(sugar))
    ;
        print_dialog("Cashier: We don't have it."),nl
    ).

/* Amplitron Club */

floor(amplitron_club, ground_floor).

pick_up_money :-
    money_taken,
    true.

pick_up_money :-
    write("You see a 20 zl bill on the floor and pick it up."), nl,
    add_money(20),
    assert(money_taken).


describe(amplitron_club) :-
    write("You're in the amplitron_club."), nl,
    write("There is a door to the ugly_corridor."), nl,
    write("People are chilling, listening to music."), nl,
    pick_up_money, !.


/* CISCO Academy */

floor(cisco_academy, ground_floor).

describe(cisco_academy) :-
    write("You're by the cisco_academy."), nl,
    write("There is an ugly_corridor to your right."), nl,
    write("You can go to the left_elevator from here."), nl,
    write("It shows it's on the -|_th floor..."), nl,
    write("Nothing interesting here..."), nl.


/* Library */

floor(library, ground_floor).

describe(library) :-
    write("You're in the library."), nl,
    write("There is a door to the ugly_corridor."), nl,
    write("The librarian looks at you as if something is really off..."), nl,
    write("*Is it because of those 10 books from last year, which I have never returned?*"), nl,
    write("*I'm pretty sure I lost them all. I should probably pay the fee...*"), nl.

library_price(150).

talk(librarian) :-
    i_am_at(library),
    talked_to(librarian),
    print_dialog("librarian: Shhh... this is a library."),
    !.

talk(librarian) :-
    i_am_at(library),
    print_dialog("You: Good afternoon ma'am. I would like to pay the fees for the books I never returned. You see... the thing is I've lost them."), nl,
    library_price(P),
    string_concat("librarian: Finally!!! You should have done it a long time ago mister. It's gonna be ", P, Part1),
    string_concat(Part1, " zl. Better pay now because the fine is going up real fast.", Final),
    print_dialog(Final), nl,
    money(X),
    write("1. Pay the fine."), nl,
    write("2. Don't pay the fine."), nl,
    read(Choice), nl,
    ( X >= P, Choice = 1 ->
        print_dialog("You: Here you go."), nl,
        spend_money(P),
        print_dialog("*Holy cow I am BROKE*"), nl,
        add_respect(20),
        assert(talked_to(librarian))
    ;
        print_dialog("You: Oh I am so sorry, I don't have this much money"), nl,
        NewPrice is P + 50,
        retract(library_price(P)),
        assert(library_price(NewPrice)),
        string_concat("librarian: You better bring it soon. Next time it is going to be ", NewPrice, Part1_2),
        string_concat(Part1_2, ".", Final_2),
        print_dialog(Final_2), nl
    ).


/* Nice mens toilet */

floor(nice_mens_toilet, ground_floor).

describe(nice_mens_toilet) :-
    cleaning_lady_helped,
    write("You're in the nice looking men's toilet."), nl,
    write("You can go back to the ugly corridor from here."), nl,
    write("Nothing interseting here."), nl, !.

describe(nice_mens_toilet) :-
    write("You're in the nice looking men's toilet."), nl,
    write("You can go back to the ugly_corridor from here."), nl,
    write("You can hear the cleaning_lady screaming in a cabin."), nl,
    write("Not the one you've destroyed before though."), nl,
    write("cleaning_lady: Oh my God, It won't flush... it won't go down1"), nl,
    write("               what should I do now. I need somebody strong"), nl,
    write("               who could unclog this toilet!"), nl, !.

talk(cleaning_lady) :-
    i_am_at(nice_mens_toilet),
    cleaning_lady_helped,
    print_dialog("cleaning_lady: Thank you very much good man!"), nl, !.

talk(cleaning_lady) :-
    i_am_at(nice_mens_toilet),
    print_dialog("You: I'm something of a strong boy myself, you know."), nl,
    print_dialog("cleaning_lady: Oh, please help me to unclog the toilet!"), nl,
    print_dialog("You: Will do, ma'am. Don't you worry."), nl,
    print_dialog("You got down to it like a superhero."), nl,
    print_dialog("Unfortunatelly, a group of your friends saw you getting hit by a splashing toilet water."), nl,
    add_respect(-20),
    print_dialog("Unwavered with this occurance you continue your mission."), nl,
    print_dialog("toilet: splash"), nl,
    print_dialog("toilet: splash"), nl,
    print_dialog("toilet: splash"), nl,
    print_dialog("toilet: whooooooosh *SUCCESS*"), nl,
    print_dialog("cleaning_lady: Thank you very much good man!"), nl,
    add_respect(50), nl,
    assert(cleaning_lady_helped), !.


/* Paths */

path(coatroom, ugly_corridor).
path(ugly_corridor, coatroom).

path(ugly_corridor, caffe).
path(caffe, ugly_corridor).

path(ugly_corridor, amplitron_club).
path(amplitron_club, ugly_corridor).

path(ugly_corridor, cisco_academy).
path(cisco_academy, ugly_corridor).

path(ugly_corridor, library).
path(library, ugly_corridor).

path(ugly_corridor, nice_mens_toilet).
path(nice_mens_toilet, ugly_corridor).
