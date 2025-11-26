:- dynamic beginning/1.
:- dynamic talked_to/1.
:- dynamic i_am_at/1.
:- dynamic object_at/2.
:- multifile object_at/2.

path(lecture_133, corridor_F).
path(corridor_F, lecture_133).
path(left_corridor, corridor_D).
path(corridor_D, left_corridor).
path(left_corridor,left_elevator).
path(left_corridor, womens_toilet).
path(womens_toilet, left_corridor).
path(corridor_D, lecture_161).
path(lecture_161, corridor_D).
path(corridor_D, corridor_E).
path(corridor_E, corridor_D).
path(corridor_E, deans_office).
path(deans_office, corridor_E).
path(corridor_E, mens_toilet).
path(mens_toilet, corridor_E).
path(corridor_E, corridor_F).
path(corridor_F, corridor_E).

path(corridor_F, right_corridor).
path(right_corridor, corridor_F).
path(right_corridor, right_elevator).
path(right_elevator, right_corridor).


draw_map(first_floor) :-
        write("                [left_elevator]     [lecture_161]    [mens_toilet]    [lecture_133]    [right_elevator]"),nl,nl,
        write("[womens_toilet]--[left_corridor]-----[corridor_D]-----[corridor_E]----[corridor_F]-----[right_corridor]"),nl,nl,
        write("                                                     [deans_office]").


floor(lecture_161, first_floor).
floor(right_corridor, first_floor).

/* lecture 133 */

floor(lecture_133, first_floor).

object_at(phone_charger, lecture_133).
object_at(money_banknote, lecture_133).

describe(lecture_133) :-
    \+ beginning(lecture_133),!,
    assert(beginning(lecture_133)),
    write("Whaat how did it happen. Something is off."),nl,
    write("I need to find the dean's office."),nl,
    write("There are only few students in the room,"),nl,
    write("there is a student right in front of you."),nl,
    write("Type talk(student_133) to make a conversation."),nl,
    write("I can leave or stay here and die from boredom"),nl,
    write("...is there nothing that catches your attention??"),nl.


describe(lecture_133):-
    beginning(lecture_133),
    write("You are in lecture 133."),nl,
    write("There are still some students in the room."),nl,
    write("there is a student right in front of you."),nl,
    write("Type talk(student_133) to make a conversation."),nl,
    write("You can leave or stay here and die from boredom"),nl,
    write("...is there nothing that catches your attention??"),nl.



talk(student_133):-
    i_am_at(lecture_133),
    print_dialog("Student: You know what, I think I'm done with this class."), nl,
    print_dialog("Student: It is soooo boring, most people can't take it anymore."), nl,
    print_dialog("You: Yeah, I totally agree with you."), nl,
    print_dialog("You: Bro I got this weird message from our faculty, look."),nl,
    print_dialog("Student: Oh damn, It doesn't look good. Better go talk to the Dean bro..."),nl.


/* corridor F */

floor(corridor_F, first_floor).

describe(corridor_F) :-
    write("You are at corridor_F."),nl,
    write("*Damnn i love the smell of EiTI*"),nl,
    write("You can not go down the stairs from here."),nl,
    write("Three big guys are blocking the way."),nl,
    write("Also you see two groups which are boys and girls."),nl,
    write("*I can talk to them, they seem friendly*"),nl,
    write("You are near the big head monument."),nl,
    write("It's huge and scary. There is someone standing."),nl,
    write("and looking at you, a guy with a hat."),nl,
    write("Hints: "),nl,
    write("type: talk(boys_group)."),nl,
    write("type: talk(girls_group)."),nl,
    write("type: talk(guy_with_a_hat)."),nl.

talk(boys_group):-
    talked_to(boys_group),
    print_dialog("Boys: Wait don't interrupt the video."),!.

talk(boys_group):-
    i_am_at(corridor_F),
    print_dialog("You: Hey guys, what are you doing here?"),nl,
    print_dialog("Boys: We are watching video of a dog playing a piano."),nl,
    print_dialog("You: Cool, can I join you?"),nl,
    print_dialog("Boys: Sure, come watch with us!"),nl,
    assert(talked_to(boys_group)),
    add_respect(5).

talk(girls_group):-
    i_am_at(corridor_F),
    print_dialog("You: Heyy girls"),nl,
    print_dialog("Girls: What do you want?"),nl,
    print_dialog("Girls: What year you are??"),nl,
    write("type: "),
    read(_Year),nl,
    print_dialog("Girls: pfff get out of here."),nl.

talk(guy_with_a_hat):-
    i_am_at(corridor_F),
    write("Student with a hat approaches you"),nl,
    print_dialog("Hat_guy:You know that if you kiss the monument in the forehead.."), nl,
    print_dialog("Big Head Monument: ..."), nl,
    print_dialog("Hat_guy: you will do great on your next exam."), nl,
    print_dialog("You: ehhhh, such bullshit."), nl,
    print_dialog("Hat_guy: hehe (started vanishing) "), nl.


/* womens toilet left */

floor(womens_toilet, first_floor).


describe(womens_toilet) :-
    write("You are in the women's toilet."),nl,
    write("Someone is in the cabin, you can say something."),nl,
    write("but do it in a girl's voice."),nl,
    write("You can leave the toilet."),nl,
    write("Hint: "),nl,
    write("type: talk(cabin_occupant)."),nl.


talk(cabin_occupant):-
    i_am_at(womens_toilet),
    talked_to(cabin_occupant),
    !,
    write("Some girl entered the toilet and started screaming at you."),nl,
    write("You must quickly leave the toilet."),nl.

talk(cabin_occupant):-
    i_am_at(womens_toilet),
    print_dialog("You: hii, how long??"),nl,
    print_dialog("Cabin occupant: Ughh, forever..."),nl,
    print_dialog("Cabin occupant: take it and get out of here!"),nl,
    print_dialog("..something just hit your leg."),nl,
    write("You received a toilet paper"),nl,
    assert(holding(toilet_paper)),nl,
    assert(talked_to(cabin_occupant)),
    print_dialog("You: thank youu girl."),nl.

/* corridor E */

floor(corridor_E, first_floor).

describe(corridor_E) :-
    write("You are standing near the dean's office."),nl,
    write("You can go to the mens_toilet."),nl,
    write("You can go to the corridor_F."),nl,
    write("You can go to the corridor_E."),nl,
    write("You see student with cool glasses nearby."),nl,
    write("Hint: "),nl,
    write("type: talk(student)."),nl.


talk(student):-
    talked_to(student),
    print_dialog("Student: hey bro, have a nice day!"),!.

talk(student):-
    i_am_at(corridor_E),
    print_dialog("You: The dean's office is closed, do you know when it will open?"),nl,
    print_dialog("Student: Listen carefully if you want to get in there tonight."),nl,
    print_dialog("Student: You need to make some friends and by friends I mean respect."),nl,
    print_dialog("Student: or start screaming 'Szanowna Magnificiencjo' in front of the dean's office"),nl,
    print_dialog("You: thanks for the tip!"),nl.

/* Man toilet */

floor(mens_toilet, first_floor).

describe(mens_toilet) :-
    write("You see group of guys minding their business, interact with them."),nl,
    write("You see freshman is standing in the queue to cabin."),nl,
    write("You can go to the corridor_E."),nl,
    write("Hint: "),nl,
    write("type: talk(toilet_guys)."),nl,
    write("type: talk(freshman)."),nl.

talk(toilet_guys):-
    talked_to(toilet_guys),
    print_dialog("Guys: bro dont block others, we have the urge."),!.

talk(freshman):-
    talked_to(freshman),
    print_dialog("Freshman: You are a real savior!"),nl,
    !.

talk(freshman):-
    i_am_at(mens_toilet),
    print_dialog("Frehman: Do you have paper?"),nl,
    print_dialog("Freshman: I NEED IT please help me"),nl,
    ( holding(toilet_paper) ->
        (
            print_dialog("You: here take it"),nl,
            print_dialog("Freshman: THANK YOU SO MUCH BRO"),nl,
            retract(holding(toilet_paper)),
            assert(talked_to(freshman)),
            add_respect(10)
        )
    ;
        (
            print_dialog("You: sorry I dont have any"),nl,
            print_dialog("Freshman: ....... I will shit myself"),nl
        )
    ).


talk(toilet_guys):-
    i_am_at(mens_toilet),
    print_dialog("Guys: What is the best toilet in EiTI?"),nl,
    print_dialog("You: best toilet??"),nl,
    print_dialog("Guys: yep choose quickly."),nl,
    toilet_options,nl,
    write("type: "),
    read(X),nl,
    ( X = 1 ->
        (
            print_dialog("Guys: look around man wtf!"),
            add_respect(-5)
        )
    ; X = 2 ->
        (
            print_dialog("Guys: OG toilet is the best!"),nl,
            print_dialog("Guys: AUAUAUAU"),
            add_respect(10),
            assert(talked_to(toilet_guys))
        )
    ; X = 3 ->
        (
            print_dialog("Guys: basement toilet is small and cozy but it is incorrect answer"),nl,
            print_dialog("Someone: but the lock is broken there..."),nl,
            print_dialog("You: oh damn i didnt know that"),nl

        )
    ;
        print_dialog("Guys: what??"),nl
    ).

toilet_options :-
    write("1. The toilet near dean office"),nl,
    write("2. The OG toilet on the ground floor "),nl,
    write("3. The small toilet in the basement"),nl.

/* dean office */

floor(deans_office, first_floor).

describe(deans_office) :-
    write("You are in the dean office."),nl,
    write("The dean is sitting at his desk, looking at you"),nl,
    write("You can try talk to him"),nl.

talk(dean):-
    talked_to(dean),
    print_dialog("Dean: I have nothing more to say to you."),nl, !.

talk(dean):-
    i_am_at(deans_office),
    print_dialog("Dean: Well, well , well who do we have here."),nl,
    print_dialog("You: Hello sir, I would like to discuss the email on outlook."),nl,
    print_dialog("Dean: oh shit, fucking OUTLOOK I HATE IT!"),nl,
    print_dialog("Dean: sit and drink with me, you busted your ass for it"),nl,
    print_dialog("He poured you a glass of \"Duch Puszczy.\""),nl,
    print_dialog("You: Heh, who am I to refuse?"), nl,
    write("------------------------------------------"),nl,
    write("What a beautiful day on EiTI.."),nl.

/* corridor D*/

floor(corridor_D, first_floor).

describe(corridor_D) :-
    write("You are at corridor_D."), nl,
    write("You can go to lecture_161."), nl,
    write("There is a student sitting on the bench."), nl,
    write("Hint: "),nl,
    write("type: talk(bench_student)."),nl.

talk(bench_student) :-
    talked_to(bench_student),
    print_dialog("Student: give me some peace bro."), nl,
    print_dialog("Student: I am dreaming about STUDIA 4 site."), nl,
    print_dialog("You: It would be a gamechanger for modern technology."),nl,!.

talk(bench_student) :-
    i_am_at(corridor_D),
    print_dialog("Student: WATEER WATER."), nl,
    print_dialog("You: What happened?"), nl,
    print_dialog("Student: I had the BEST party in my life."), nl,
    print_dialog("Student: but right now I have a hangover."), nl,
    print_dialog("Student: pls give me some water."), nl,
    ( holding(water_bottle) ->
        (
            print_dialog("You: here you go bro."), nl,
            print_dialog("Student: THANK YOU. "), nl,
            print_dialog("Student: here take this."), nl,
            write("You got bag of flour"), nl,
            assert(holding(bag_of_flour)), nl,
            retract(holding(water_bottle)),
            assert(talked_to(bench_student)),
            add_respect(10)
        )
    ;
        (
            print_dialog("You: sorry I dont have any."), nl,
            print_dialog("Student: Sahara damn... I will die here."), nl
        )
    ).


/*lecture 161*/
floor(lecture_161, first_floor).

describe(lecture_161) :-
    write("You are in lecture_161."), nl,
    write("*differential equations and integrals..uh what a nightmare*"),nl,
    write("There is a girl near the door."), nl,
    write("You can go to the corridor_D."), nl,
    write("Hint: "),nl,
    write("type: talk(girl_161)."),nl.

talk(girl_161) :-
    talked_to(girl_161),
    print_dialog("Girl: it was a pleasure doing business with you."), nl, !.

talk(girl_161) :-
    i_am_at(lecture_161),
    print_dialog("Girl: psss do you have a phone charger?"), nl,
    print_dialog("You: maybe..."), nl,
    print_dialog("Girl: I really need it, my battery is dying."), nl,
    print_dialog("Girl: My firm is making the best hooch in the city but i cant call my clients without my phone."), nl,
    print_dialog("Girl: dont fuck with me."), nl,
    print_dialog("You: chill I will check my bag."),nl,
    ( holding(phone_charger) ->
        (
            print_dialog("You: here you go."), nl,
            print_dialog("Girl: nice lets make some money."), nl,
            assert(talked_to(girl_161)),nl,
            retract(holding(phone_charger)),
            add_respect(10)
        )
    ;
        (
            print_dialog("You: sorry no can do."),nl,
            print_dialog("Girl: you will regret it .."), nl,
            add_respect(-5)
        )
    ).

/* left corridor */
floor(left_corridor, first_floor).
object_at(pen, left_corridor).

describe(left_corridor) :-
    write("You are near left_elevator."), nl,
    write("There are many students here but"), nl,
    write("Telekomuna group just teleported here."), nl,
    write("*oh man I need to be sneaky beaky or I will never get through them*"), nl,
    write("You can go to the corridor_D"), nl.

/* right corridor */
describe(right_corridor) :-
    write("You are in the right_corridor."), nl,
    write("You are smelling something extraordinary."), nl,
    write("*wow there is a mouse in the bin*"), nl,
    write("*...what are you looking at*"), nl,
    write("Hint: "),nl,
    write("type: talk(mouse)."),nl.

talk(mouse) :-
    i_am_at(right_corridor),
    talked_to(mouse),
    print_dialog("Mouse: I am the Guardian of this faculty."), nl, !.

talk(mouse) :-
    i_am_at(right_corridor),
    print_dialog("Mouse: welcome dear student I am mouse Ratatouille"), nl,
    print_dialog("Mouse: I see you are in need of some help"), nl,
    print_dialog("You: yes, I need to talk to the dean"), nl,
    print_dialog("Mouse: interesting I will sell you something that is extraordinary"), nl,
    print_dialog("Mouse: Only for 10zl, DEAL??"), nl,
    deal_options, nl,
    write("type: "),
    read(X), nl,
    ( X = 1 ->
        (
            money(M),
            ( M >= 10 ->
                (
                    print_dialog("Mouse: here you go."), nl,
                    print_dialog("You received a bottle of water."), nl,
                    assert(holding(water_bottle)), nl,
                    spend_money(10),
                    assert(talked_to(mouse))
                )
            ;
                print_dialog("Mouse: you dont have enough money poor creature."), nl
            )
        )
    ; X = 2 ->
        (
            print_dialog("Mouse: You lost a great deal, FUCK YOU human."), nl
        )
    ;
        print_dialog("Mouse: I don't understand."), nl
    ).

deal_options :-
    write("1. Buy it"), nl,
    write("2. no wayy its a scam "), nl.
