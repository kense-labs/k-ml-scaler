---- MODULE Contract ----
\* sync: ee1cbea100ab75fa65cef52903485c920784bbe6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@ee1cbea
\* anchor accepted: verification/model.k:6@ee1cbea
\* anchor post: verification/model.k:6@ee1cbea
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5}
Observed == {3,5}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@ee1cbea
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
