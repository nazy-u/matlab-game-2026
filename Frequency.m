% Enum classes for how frequent a random event can happen,
% which also tell how long to cool down before triggering again

classdef Frequency < uint8
    enumeration
        Anytime (1) 
        Daily   (2) 
        Weekly  (3)
        Once    (4)
    end
end