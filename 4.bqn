i←•FLines "input/4.txt"

Good←∧´·(1≥·≠⊢/˜∊∧¬∘∊⟜"? ")˘·⍉⟨↑⟩⊸∾⊸⥊
Best←{+⟜1•_while_(¬Good⟜𝕩)1}

Part1←+´Best¨
Part2←Best∾

•Show Part1 i
•Show Part2 i

•Out "timed (100 runs)"
•Show 100 Part1•_timed i
•Show 100 Part2•_timed i
