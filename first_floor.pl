/* lecture 133 */
describe(lecture_133) :-
    write("You are at lecture. How did you appeared here?"),nl,
    write("there is a student right in front of you."),nl,
    write("Type talk(student1) to make a conversation"),nl,
    write("There is a corridor behind you."),nl,
    write("You can go there or stay here and die from boredom"),nl,
    write("or you can check rows in the room"),nl,
    write("to do that type go(row_number)"),nl.

/* corridor */
describe(corridor_133) :-
    write("You are at corridor."),nl,
    write("*Damnn i love the smell of EiTI"),nl,
    write("You can not go down the stairs from here."),nl,
    write("Three big guys are blocking the way."),nl,
    write("You can go down the hall to the room 122"),nl,
    write("You can go down the hall to dean office"),nl,
    write("You can go toward the room 116"),nl,
    write("You can go toward the room 119"),nl,
    write("You can go toward the big head monument"),nl,
    write("You can go to the lecture_133 from here"),nl,
    write("Also you see two groups which are boys and girls"),nl,
    write("* I can talk to them, they seem friendly"),nl.

describe(corridor_room_122) :-
    write("You are near room 122."),nl,
    write("There are two students talking"),nl,
    write("You see woman toilet"),nl,
    write("You see elevator"),nl,
    write("You can come back to corridor"),nl.

describe(woman_toilet) :-
    write("You are in the woman toilet."),nl,
    write("You can check the cabin"),nl,
    write("You can leave the toilet"),nl.

describe(corridor_dean_office) :-
    write("You are standing near the dean office"),nl,
    write("You can go to the boss room"),nl,
    write("You can go to the man toilet"),nl,
    write("You can go back to corridor"),nl,
    write("You can go to the lecture 161"),nl,
    write("You see one student nearby"),nl.


describe(man_toilet) :-
    write("You see 4 guys minding their business, interact with them"),nl,
    write("You can use the cabin"),nl,
    write("You can use the urinal"),nl.

describe(corridor_room_116) :-
    write("You are near room 116."),nl,
    write("Students are learning something, probably kolos will destroy them"),nl,
    write("Maybe I should help them?"),nl,
    write("You can go back to corridor"),nl.

describe(corridor_room_119) :-
    write("You are near room 119."),nl,
    write("There is something on the door"),nl,
    write("*What is this wall of text"),nl,
    write("You can go back to corridor"),nl.

describe(big_head_monument) :-
    write("You are near the big head monument."),nl,
    write("It's huge and scary but there is someone else"),nl,
    write("Guy with a hat is looking at you"),nl.
    /* interaction */

describe(dean_room) :-
    write("You are in the dean office."),nl,
    write("The dean is sitting at his desk, looking at you"),nl,
    write("You can try to talk to him"),nl.

describe(corridor_161) :-
    write("You are at corridor near lecture 161."),nl,
    write("There is a professor walking in circle"),nl,
    write("You can go to the lecture 161"),nl,
    write("You can go toward the room 102"),nl,
    write("You can try to talk to him"),nl.

path(lecture_133, corridor).
path(corridor, lecture_133).

talk(student1):-
    i_am_at(lecture_133),
    write("Hi"), nl,
    write("You are "),nl.
