% Enum classes for how frequent a random event can happen

classdef Frequency < uint8
    enumeration
        Anytime (1) % A: Multiple times a day
        Daily   (2) % D: Once every day
        Weekly  (3) % W: Once every week
    end
end