---- MODULE Contract ----
\* sync: 61794f8a2b9b790ad762cb9afd5f5e622cb69337
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@61794f8
\* anchor accepted: verification/model.k:5@61794f8
\* anchor post: verification/model.k:5@61794f8
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8,9,10}
Observed == {5,6,7,8,9,10}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@61794f8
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
