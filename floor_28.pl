describe(floor_28) :-
    write("*Am I at the 28th floor?*"), nl,
    write("*No... it must be a halucination*"), nl,
    write("*I should get back to the elevator*"), nl,
    write("It seems like both left and right_elevators became one."), nl,
    write("You can use whichever you want."), nl.


path(left_elevator, floor_28).
path(floor_28, left_elevator).

path(right_elevator, floor_28).
path(floor_28, right_elevator).
