describe(left_elevator) :-
    write("You're in the left elevator."), nl,
    write("From here you can go to:"), nl,
    write("-1) left_wing"), nl,
    write("0) coatroom"), nl,
    write("1) corridor_dean_office"), nl,
    write("28) floor_28 *Am I getting crazy? Probably...*"), nl.

path(coatroom, left_elevator).
path(left_elevator, coatroom).

path(left_wing, left_elevator).
path(left_elevator,left_wing).

path(left_corridor, left_elevator).
path(left_elevator,left_corridor).

describe(right_elevator) :-
    write("You're in the right elevator."), nl,
    write("From here you can go to:"), nl,
    write("-1) right_wing"), nl,
    write("0) cisco_academy"), nl,
    write("1) corridor_dean_office"), nl,
    write("28) floor_28 *Am I getting crazy? Probably...*"), nl.

path(cisco_academy, right_elevator).
path(right_elevator, cisco_academy).

path(right_wing, right_elevator).
path(right_elevator,right_wing).

path(right_corridor, right_elevator).
path(right_elevator,right_corridor).
