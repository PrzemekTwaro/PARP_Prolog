draw_map(first_floor) :-
        write("                [left_elevator]     [lecture_161]    [man_toilet]    [lecture_133]    [right_elevator]"),nl,nl,
        write("[woman_toilet]--[left_corridor]-----[corridor_D]-----[corridor_E]----[corridor_F]-----[right_corridor]--[woman_toilet]"),nl,nl,
        write("                                                     [dean_office]").


floor(lecture_161, first_floor).
floor(right_corridor, first_floor).

/* lecture 133 */

floor(lecture_133, first_floor).

describe(lecture_133) :-
    write("You are at lecture. How did you appeared here?"),nl,
    write("there is a student right in front of you."),nl,
    write("Type talk(student1) to make a conversation"),nl,
    write("I can leave  or stay here and die from boredom"),nl,
    write("...or you can check rows in the room"),nl,
    write("to do that type go(row_number)"),nl.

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


/* woman toilet */

floor(woman_toilet, first_floor).

describe(woman_toilet) :- %right%
    write("You are in the woman toilet."),nl,
    write("You can check the cabin"),nl,
    write("You can leave the toilet"),nl.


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
    write("You see 4 guys minding their business, interact with them"),nl,
    write("You can use the cabin"),nl,
    write("You can use the urinal"),nl.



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
/*TO DO*/
    write("xd"),nl.

path(lecture_133, corridor).
path(corridor, lecture_133).
path(left_corridor, corridor_D).
path(corridor_D, left_corridor).
path(left_corridor,left_elevator).
path(left_corridor, woman_toilet).
path(woman_toilet, left_corridor).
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

talk(student1):-
    i_am_at(lecture_133),
    write("Hi"), nl,
    write("You are "),nl.