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
