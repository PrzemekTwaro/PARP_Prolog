describe(elevator) :-
    write("You're in the elevator."), nl,
    write("From here you can go to:"), nl,
    write("-1) dungeon"), nl,
    write("0) ugly_corridor"), nl,
    write("1) corridor_dean_office"), nl,
    write("28) floor_28 *Am I getting crazy? Probably...*"), nl.

path(elevator, dungeon).
path(dungeon, elevator).

path(elevator, ugly_corridor).
path(ugly_corridor, elevator).

path(elevator, corridor_dean_office).
path(corridor_dean_office, elevator).

path(elevator, floor_28).
path(floor_28, elevator).

flor(ugly_corridor,ground_floor).
flor(left_wing,basement).
flor(corridor_A,basement).
flor(corridor_B,basement).
flor(corridor_C,basement).
flor(wrs,basement).
flor(lab_09,basement).
flor(chill_zone,basement).
flor(right_wing,basement).
flor(restroom,basement).
flor(left_elevator,none).



path(left_elevator,ugly_corridor).
path(ugly_corridor,left_elevator).
describe(left_elevator) :-
    write("You're in the left elevator."), nl,
    write("From here you can go to:"), nl,
    write("-1) left_wing"), nl,
    write("0) ugly_corridor"), nl,
    write("1) corridor_dean_office"), nl,
    write("28) floor_28 *Am I getting crazy? Probably...*"), nl.

describe(right_elevator) :-
    write("You're in the right elevator."), nl,
    write("From here you can go to:"), nl,
    write("-1) right_wing"), nl,
    write("0) ugly_corridor"), nl,
    write("1) corridor_dean_office"), nl,
    write("28) floor_28 *Am I getting crazy? Probably...*"), nl.
