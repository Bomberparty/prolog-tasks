fn(X, Res) :-
    (
        X = 0,
        Res is 1
    );
    Res is (1 + X)**(2/3).


approxfn(I, K, X, Xf, _, _, Res) :-
    I = 0,
    approxfn(1, K, X, Xf, (2/3), 1, Res).

approxfn(I, K, X, Xf, P, Sx, Res) :-
    I = 1, 
    P1 is P * (((2/3) - I) / (I + 1)),
    Sx1 is Sx + P*X, 
    X1 is X*Xf,
    approxfn(I+1, K, X1, Xf, P1, Sx1, Res).

approxfn(I, K, _, _, _, Sx, Res) :-
    I > K,
    Res = Sx. 

approxfn(I, K, X, Xf, P, Sx, Res) :-
    P1 is P * (((2/3) - I) / (I + 1)),
    Sx1 is Sx + P*X,
    X1 is X*Xf, 
    approxfn(I+1, K, X1, Xf, P1, Sx1, Res).


printfunctioninfo(N, X):-
    X > -1,
    X < 1,
    N >= 1,
    fn(X, Res1),
    approxfn(0, N, X, X, 1, 0, ApproxRes1),
    Error is (Res1 - ApproxRes1),
    (
        (
            Error > 0,
            AbsError is Error
        );
        (
            AbsError is -Error
        )
    ),
    format("function(~a) = ~6f \n", [X, Res1]),
    format("approxFunction(~a) = ~6f \n", [X, ApproxRes1]),
    format("(n = ~a)\n", [N]),
    format("AbsError = ~6f\n", [AbsError]).

examples:-
    printfunctioninfo(4, 0.5),
    nl,
    printfunctioninfo(10, 0.5),
    nl,
    printfunctioninfo(20, 0.5).