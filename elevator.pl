/* ground_floor */

floor(ugly_corridor,ground_floor).

/* basement */

floor(left_wing,basement).
floor(corridor_A,basement).
floor(corridor_B,basement).
floor(corridor_C,basement).
floor(wrs,basement).
floor(lab_09,basement).
floor(chill_zone,basement).
floor(right_wing,basement).
floor(restroom,basement).
floor(left_elevator, none).
floor(right_elevator, none).

/* first_floor */

floor(left_corridor, first_floor).
floor(woman_toilet, first_floor).
floor(corridor_D, first_floor).
floor(dean_office, first_floor).
floor(corridor_E, first_floor).
floor(man_toilet, first_floor).
floor(corridor_F, first_floor).
floor(lecture_161, first_floor).
floor(lecture_133, first_floor).
floor(right_corridor, first_floor).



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