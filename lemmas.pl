% Machine-checked lemmas for barcount: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(division_identity).
lemma_name(unit_notes_never_cross).
lemma_name(crossings_bounded).

lemma(division_identity, Ds, bars(F, R, _)) :- sum_list(Ds, S), S =:= 16*F + R, R >= 0, R < 16.
lemma(unit_notes_never_cross, Ds, bars(_, _, Cs)) :- forall(member(I, Cs), (nth1(I, Ds, D), D >= 2)).
% each interior bar line is crossed by at most one note
lemma(crossings_bounded, _, bars(F, R, Cs)) :- length(Cs, K), ( R > 0 -> K =< F ; K =< max(0, F - 1) ).
