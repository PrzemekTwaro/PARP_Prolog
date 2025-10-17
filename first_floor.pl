describe(lecture_131) :-
    write("You are at lecture. How did you appeared here?"),nl,
    write("there is a student right in front of you."),nl,
    write("Type talk(student1) to make a conversation"),nl,
    write("There is a corridor behind you."),nl,
    write("You can go there or stay here and die from boredom"),nl.

describe(corridor) :-
    write("You are at corridor."),nl,
    write("You can go to the lecture_131 from here"),nl.

path(lecture_131, corridor).
path(corridor, lecture_131).

talk(student1):-
    i_am_at(lecture_131),
    write("Hi"), nl
    .