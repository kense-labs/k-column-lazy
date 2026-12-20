---- MODULE Contract ----
\* sync: 7f3dfae620fb748ce3425261999e7eb35f595562
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7f3dfae
\* anchor accepted: verification/model.k:5@7f3dfae
\* anchor post: verification/model.k:5@7f3dfae
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,5,6,8,9,11,12,14}
Observed == {2,5,6,8,9,11,12,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7f3dfae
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
