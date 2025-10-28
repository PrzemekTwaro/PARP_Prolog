/* lecture 133 */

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
    write("* I can talk to them, they seem friendly"),nl,
    write("You are near the big head monument."),nl,
    write("It's huge and scary but there is someone else"),nl,
    write("Guy with a hat is looking at you"),nl.


/* right corridor */
describe(woman_toilet) :- %right%
    write("You are in the woman toilet."),nl,
    write("You can check the cabin"),nl,
    write("You can leave the toilet"),nl.


/* corridor B*/
describe(corridor_B) :-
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



/* dean office */
describe(dean_office) :-
    write("You are in the dean office."),nl,
    write("The dean is sitting at his desk, looking at you"),nl,
    write("You can try to talk to him"),nl.

/* corridor A*/
describe(corridor_A) :-
    write("You are at corridor."),nl,
    write("You can go to lecture 161"),nl.

/* left corridor */
describe(left_corridor) :-
    write("You are near room 102."),nl,
    write("There are many students here"),nl,
    write("You can go back to corridor near lecture 161"),nl.

path(lecture_133, corridor).
path(corridor, lecture_133).
path(left_corridor, corridor_A).
path(corridor_A, left_corridor).
path(left_corridor,left_elevator).
path(left_corridor, woman_toilet).
path(woman_toilet, left_corridor).
path(corridor_A, corridor_B).
path(corridor_B, corridor_A).
path(corridor_B, dean_office).
path(dean_office, corridor_B).
path(corridor_B, man_toilet).
path(man_toilet, corridor_B).
path(corridor_B, corridor_C).
path(corridor_C, corridor_B).
path(corridor_C, lecture_161).
path(lecture_161, corridor_C).
path(corridor_C, right_corridor).
path(right_corridor, corridor_C).
path(right_corridor, right_elevator).
path(right_elevator, right_corridor).

talk(student1):-
    i_am_at(lecture_133),
    write("Hi"), nl,
    write("You are "),nl.