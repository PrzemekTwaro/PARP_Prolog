%ground_floor%
flor(ugly_corridor,ground_floor).

%basement%
flor(left_wing,basement).
flor(corridor_A,basement).
flor(corridor_B,basement).
flor(corridor_C,basement).
flor(wrs,basement).
flor(lab_09,basement).
flor(chill_zone,basement).
flor(right_wing,basement).
flor(restroom,basement).
flor(left_elevator, none).
flor(right_elevator, none).

%first_floor%
flor(left_corridor, first_floor).
flor(woman_toilet, first_floor).
flor(corridor_D, first_floor).
flor(dean_office, first_floor).
flor(corridor_E, first_floor).
flor(man_toilet, first_floor).
flor(corridor_F, first_floor).
flor(lecture_161, first_floor).
flor(lecture_133, first_floor).
flor(right_corridor, first_floor).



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