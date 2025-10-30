describe(left_elevator) :-
    write("You're in the left elevator."), nl,
    write("From here you can go to:"), nl,
    write("-1) left_wing"), nl,
    write("0) ugly_corridor"), nl,
    write("1) corridor_dean_office"), nl,
    write("28) floor_28 *Am I getting crazy? Probably...*"), nl.

path(left_elevator,ugly_corridor).
path(ugly_corridor,left_elevator).
path(left_elevator,left_wing).
path(left_elevator,left_corridor).


describe(right_elevator) :-
    write("You're in the right elevator."), nl,
    write("From here you can go to:"), nl,
    write("-1) right_wing"), nl,
    write("0) ugly_corridor"), nl,
    write("1) corridor_dean_office"), nl,
    write("28) floor_28 *Am I getting crazy? Probably...*"), nl.

path(right_elevator,right_wing).
path(right_elevator,right_corridor).