:- dynamic beginning/1.
:- dynamic talked_to/1.
:- dynamic i_am_at/1.

path(lecture_133, corridor).
path(corridor, lecture_133).
path(left_corridor, corridor_D).
path(corridor_D, left_corridor).
path(left_corridor,left_elevator).
path(left_corridor, woman_toilet).
path(woman_toilet, left_corridor).
path(first_cabin, woman_toilet).
path(woman_toilet, first_cabin).
path(second_cabin, woman_toilet).
path(woman_toilet, second_cabin).
path(corridor_D, corridor_E).
path(corridor_E, corridor_D).
path(corridor_E, dean_office).
path(dean_office, corridor_E).
path(corridor_E, man_toilet).
path(man_toilet, corridor_E).
path(corridor_E, corridor_F).
path(corridor_F, corridor_E).
path(corridor_F, lecture_161).
path(lecture_161, corridor_F).
path(corridor_F, right_corridor).
path(right_corridor, corridor_F).
path(right_corridor, right_elevator).
path(right_elevator, right_corridor).


draw_map(first_floor) :-
        write("                [left_elevator]     [lecture_161]    [man_toilet]    [lecture_133]    [right_elevator]"),nl,nl,
        write("[woman_toilet]--[left_corridor]-----[corridor_D]-----[corridor_E]----[corridor_F]-----[right_corridor]"),nl,nl,
        write("                                                     [dean_office]").


floor(lecture_161, first_floor).
floor(right_corridor, first_floor).

/* lecture 133 */

floor(lecture_133, first_floor).

describe(lecture_133) :-
    \+ beginning(lecture_133),!,
    assert(beginning(lecture_133)),
    write("Whaat how did it happen. Something is off"),nl,
    write("I need to find dean's office"),nl,
    write("There are only few students in the room,"),nl,
    write("there is a student right in front of you."),nl,
    write("Type talk(student1) to make a conversation"),nl,
    write("I can leave  or stay here and die from boredom"),nl,
    write("...or you can check rows in the room"),nl,
    write("to do that type go(row_number)"),nl.


describe(lecture_133):-
    beginning(lecture_133),
    write("You are in lecture 133."),nl,
    write("There are still some students in the room."),nl,
    write("there is a student right in front of you."),nl,
    write("You can leave  or stay here and die from boredom"),nl,
    write("...or you can check rows in the room"),nl,
    write("to do that type go(row_number)"),nl.


talk(student1):-
    i_am_at(lecture_133),
    print_dialog("Student1: You know what, I think I'm done with this class."), nl,
    print_dialog("Student1: The professor is so boring, most people can't take it anymore."), nl,
    print_dialog("You: Yeah, I totally agree with you."), nl,
    print_dialog("You: Bro i got this weird message from our faculty, look"),nl,
    print_dialog("Student1: oh damn, start searching for money right now!"),nl.

/* corridor F */

floor(corridor_F, first_floor).

describe(corridor_F) :-
    write("You are at corridor."),nl,
    write("*Damnn i love the smell of EiTI"),nl,
    write("You can not go down the stairs from here."),nl,
    write("Three big guys are blocking the way."),nl,
    write("Also you see two groups which are boys and girls"),nl,
    write("* I can talk to them, they seem friendly"),nl,
    write("You are near the big head monument."),nl,
    write("It's huge and scary but there is someone else"),nl,
    write("Guy with a hat is looking at you"),nl.

talk(boys_group):-
    talked_to(boys_group),
    print_dialog("Boys: wait don't interrupt the video"),!.

talk(boys_group):-
    i_am_at(corridor_F),
    print_dialog("You: Hey guys, what are you doing here?"),nl,
    print_dialog("Boys: We are watching video of a dog playing piano"),nl,
    print_dialog("You: Cool, can i join you?"),nl,
    print_dialog("Boys: Sure, come on in!"),nl,
    assert(talked_to(boys_group)),
    add_respect(5).

talk(girls_group):-
    i_am_at(corridor_F),
    print_dialog("You: Heyy girls"),nl,
    print_dialog("Girls: What do you want?"),nl,
    print_dialog("Girls: What year you are"),nl,
    write("type: "),
    read(_Year),nl,
    print_dialog("Girls: pfff get out of here"),nl.

/* woman toilet left */

floor(woman_toilet, first_floor).
object_at(toilet_paper, woman_toilet).

describe(woman_toilet) :-
    write("You are in the woman toilet."),nl,
    write("Someone is in the cabin, you can say something"),nl,
    write("but do it in a girl's voice."),nl,
    write("You can leave the toilet"),nl.

talk(cabin_occupant):-
    talked_to(cabin_occupant),
    !,
    write("Some girl entred the toilet and started screaming at you"),nl,
    write("You must quickly left the toilet"),nl.

talk(cabin_occupant):-
    i_am_at(woman_toilet),
    print_dialog("You: hii, how long"),nl,
    print_dialog("Cabin occupant: Ughh, forever..."),nl,
    print_dialog("Cabin occupant: take it and get out of here!"),nl,
    write("You received a toilet paper"),nl,
    assert(holding(toilet_paper)),

    assert(talked_to(cabin_occupant)),
    print_dialog("You: thank youu girl"),nl.

/* corridor E */

floor(corridor_E, first_floor).

describe(corridor_E) :-
    write("You are standing near the dean office"),nl,
    write("You can go to the boss room"),nl,
    write("You can go to the man toilet"),nl,
    write("You can go back to corridor"),nl,
    write("You can go to the lecture 161"),nl,
    write("You see one student nearby"),nl.


/* Man toilet */

floor(man_toilet, first_floor).

describe(man_toilet) :-
    write("You see group of guys minding their business, interact with them"),nl,
    write("You see someone is standing in the queue to cabin"),nl,
    write("You can use the urinal"),nl.


talk(guys_group):-
    talked_to(guys_group),
    print_dialog("Guys: bro dont block others, we have the urge"),!.

talk(guys_group):-
    i_am_at(man_toilet),
    print_dialog("Guys: What is the best toilet in EiTI"),nl,
    print_dialog("You: best toilet??"),nl,
    print_dialog("Guys: yep choose quicly"),nl,
    toilet_options,nl,
    write("type: "),
    read(X),nl,
    ( X = 1 ->
        (
            print_dialog("Guys: look araund man wtf!"),
            add_respect(-5)
        )
    ; X = 2 ->
        (
            print_dialog("Guys: OG toilet is the best!"),nl,
            print_dialog("Guys: AUAUAUAU"),
            add_respect(10),
            assert(talked_to(guys_group))
        )
    ; X = 3 ->
        (
            print_dialog("Guys: basement toilet is small and cozy but it is incorrect"),nl,
            print_dialog("Someone: but the lock is broken there..."),nl,
            print_dialog("You: oh damn i didnt know that"),nl,
            add_respect(5)
        )
    ;
        print_dialog("Guys: what??"),nl
    ).

toilet_options :-
    write("1. The toilet near dean office"),nl,
    write("2. The OG toilet on the ground floor "),nl,
    write("3. The small toilet in the basement"),nl.

/* dean office */

floor(dean_office, first_floor).

describe(dean_office) :-
    write("You are in the dean office."),nl,
    write("The dean is sitting at his desk, looking at you"),nl,
    write("You can try to talk to him"),nl.

/* corridor D*/

floor(corridor_D, first_floor).

describe(corridor_D) :-
    write("You are at corridor."),nl,
    write("You can go to lecture 161"),nl.

/* left corridor */

floor(left_corridor, first_floor).

describe(left_corridor) :-
    write("You are near room 102."),nl,
    write("There are many students here"),nl,
    write("You can go back to corridor near lecture 161"),nl.

describe(right_corridor) :-
    write("xd"),nl.