/* lecture 133 */
:- [basement].

draw_map(first_floor):-
        write("                [left_elevator]     [lecture_161]    [man_toilet]    [lecture_133]    [right_elevator]"),nl,nl,
        write("[woman_toilet]--[left_corridor]-----[corridor_A]-----[corridor_B]----[corridor_C]-----[right_corridor]--[woman_toilet]"),nl,nl,
        write("                                                     [dean_office]").

describe(lecture_133) :-
    write("You are at lecture. How did you appeared here?"),nl,
    write("there is a student right in front of you."),nl,
    write("Type talk(student1) to make a conversation"),nl,
    write("I can leave  or stay here and die from boredom"),nl,
    write("...or you can check rows in the room"),nl,
    write("to do that type go(row_number)"),nl.

/* corridor C*/
describe(corridor_C) :-
    write("You are at corridor."),nl,
    write("*Damnn i love the smell of EiTI"),nl,
    write("You can not go down the stairs from here."),nl,
    write("Three big guys are blocking the way."),nl,
    write("Also you see two groups which are boys and girls"),nl,
    write("* I can talk to them, they seem friendly"),nl.

/* corrideor A*/
describe(corridor_A) :-
    write("You are near lecture."),nl,
    write("There are two students talking"),nl.

/* right corridor */
describe(woman_toilet) :- %right%
    write("You are in the woman toilet."),nl,
    write("You can check the cabin"),nl,
    write("You can leave the toilet"),nl.


/* corridor D*/
describe(corridor_D) :-
    write("You are standing near the dean office"),nl,
    write("You can go to the boss room"),nl,
    write("You can go to the man toilet"),nl,
    write("You can go back to corridor"),nl,
    write("You can go to the lecture 161"),nl,
    write("You see one student nearby"),nl.

/* corridor B */
describe(man_toilet) :-
    write("You see 4 guys minding their business, interact with them"),nl,
    write("You can use the cabin"),nl,
    write("You can use the urinal"),nl.

describe(corridor_A) :-
    write("You are near room 116."),nl,
    write("Students are learning something, probably kolos will destroy them"),nl,
    write("Maybe I should help them?"),nl,
    write("You can go back to corridor"),nl.

describe(righ_corridor) :-
    write("You are near room 119."),nl,
    write("There is something on the door"),nl,
    write("*What is this wall of text"),nl,
    write("You can go back to corridor"),nl.

describe(big_head_monument) :-
    write("You are near the big head monument."),nl,
    write("It's huge and scary but there is someone else"),nl,
    write("Guy with a hat is looking at you"),nl.

describe(dean_office) :-
    write("You are in the dean office."),nl,
    write("The dean is sitting at his desk, looking at you"),nl,
    write("You can try to talk to him"),nl.

describe(corridor_room_102) :-
    write("You are near room 102."),nl,
    write("There are many students here"),nl,
    write("You can go back to corridor near lecture 161"),nl.

path(lecture_133, corridor).
path(corridor, lecture_133).

talk(student1):-
    i_am_at(lecture_133),
    write("Hi"), nl,
    write("You are "),nl.