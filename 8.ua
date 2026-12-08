# Experimental!

i ← ⊜□⊸≠@\n &fras"input/8.txt"

G ← |2 ⍣⊏(
  ⌊÷2+1√+1×8˜⊸-⊙⊸⧻
  G-₂+⊙⊸⧻˜-+÷2⊓××₂⊸⊸-₁
)

Part ← ˜(≡⌟G∪⌟+∘-₁+⇡∩⋕°□₃⇌⍚(▽¬⍜⇌\↥⊸=@\s))

Part₁ ← Part 0
Part₂ ← Part 100000000000000

&p Part₁ i
&p Part₂ i
