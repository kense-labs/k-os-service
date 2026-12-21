---- MODULE Contract ----
\* sync: 815e06a92163c7f93cabdf1d33e6a7b19b520df2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@815e06a
\* anchor accepted: verification/model.k:5@815e06a
\* anchor post: verification/model.k:5@815e06a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {20,21,22,23}
Observed == {20,21,22,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@815e06a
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
