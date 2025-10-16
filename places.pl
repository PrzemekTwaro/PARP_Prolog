

describe(lecture_131) :-
    write("You are at lecture. How did you appeared here?"),nl,
    write("there is a student right in front of you."),nl,
    write("Type interact(student1) to make a conversation"),nl,
    write("There is a corridor to the south."),nl,
    write("You can go there or stay here and die from boredom"),nl.

describe(corridor) :-
    write("You are at corridor."),nl,
    write("You can go north to join the lecture"),nl.

path(lecture_131,s,corridor).
path(corridor, n, lecture_131).