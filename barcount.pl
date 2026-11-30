%% barcount - Bar-line accountant for 4/4 rhythms
%% Based on: Music, DanceStudio
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Durs, bars(Full, Rem, Crossing)) :-
    sum_list(Durs, Total), Full is Total // 16, Rem is Total mod 16,
    crossing(Durs, 1, 0, Crossing).

crossing([], _, _, []).
crossing([D|Ds], I, T, Cs) :-
    End is T + D - 1, I1 is I + 1, T1 is T + D,
    ( T // 16 =\= End // 16 -> Cs = [I|Cs1] ; Cs = Cs1 ),
    crossing(Ds, I1, T1, Cs1).
