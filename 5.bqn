i←•FChars"input/5.txt"

S←{𝕎 𝕩}
Base←{
	𝕨𝕊x:  +⟜(𝕨⊸×)´⌽𝕩;
	𝕨𝕊⁼0: ⟨0⟩;
	𝕨𝕊⁼𝕩: 𝕨|>⌊∘÷`⌾⌽(𝕨⥊˜1+⌊𝕨⋆⁼𝕩)«˜<𝕩
}

Parse←{
	"oct": 10⊸Base 8⊸Base⁼;
	"bksp": ⌊÷⟜10;
	a‿'-'‿'>'‿b: 10⊸Base·{𝕩=a-'0'?b-'0';𝕩}¨10⊸Base⁼;
	'/'‿a: ⌊÷⟜(a-'0');
	'*'‿a: ×⟜(a-'0');
	⟨a⟩: (a-'0')+×⟜10
}¨⊢⊔˜¯1+(¬∊⟜"[] ")×·+`=⟜'['

Part1←+´·⍷⟨0⟩(⥊S⌜)⍟3˜⟨⊢⟩⊸∾
Part2←{ 𝕊fns:
	found←⟨⟩
	{
		⊑found∊˜⊑𝕩? 1↓𝕩;
		c‿n←(⊑⋈1⊸↓)𝕩
		found∾↩c
		n∾<⟜10000⊸/fns S¨c
	}•_while_(×≠)⟨0⟩
	+´found
}

fns←Parse i
•Show Part1 fns
•Show Part2 fns

# •Out "timed (1000 runs, parsing first)"
# •Show 1000 Parse•_timed i
# •Show 1000 Part1•_timed fns
# •Show 1000 Part2•_timed fns
