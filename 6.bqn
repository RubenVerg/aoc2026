P←(¬-˜⊢×·+`»⊸>)⊸⊔
C←-´×⟜⌽

i←•FLines "input/6.txt"

Parts←{q1‿q2‿q3‿x𝕊i:
	qe←∊⟜('0'+↕10)⊸P¨i
	can←⍷∾qe

	q←⊐⌾∾ qe

	# adjacency matrix
	adj←⍉⊸∨{1¨⌾(𝕩⊸⊑)0⥊˜⌽⊸⌈1+⌈´𝕩}∾(⊑≍¨1⊸↓)¨q

	# distance to corners matrix
	dist←corners(⊢+=⟜↕⟜≠)˘⟨≠corners←/2=+˝adj, ≠adj⟩⥊¯1
	front←corners⊏adj
	{
		dist+↩𝕩×front∧¯1=dist
		front↩front∨˝∘∧⎉1‿∞ adj
		𝕩+1
	}•_while_{𝕊: ⊑¯1∊⥊dist} 2

	# pick two arbitrary adjacent corners
	os←2↑⍋corners⊏⊏dist

	# assign to each point the distance from tl and tr as coordinates
	[p1,p2,p3,px]←⍉⟨os, can⊐⟨"1","2","3",x⟩⟩⊏dist

	# find coefficients of affine transform (inverse of the composition of distances→grid coords and grid coords→irl coords)
	[dx, dy]←p1-⍉p2≍p3
	[du, dv]←q1-⍉q2≍q3
	z←dx C dy
	m←z÷˜C´¨[⟨du‿dy, dx‿du⟩, ⟨dv‿dy, dx‿dv⟩]
	t←q1-m+´∘×⎉1 p1

	⟨can⊑˜/1⊸⌽⊸≡˘⍉dist, (⊣∾","∾⊢)○•Fmt´t+m+´∘×⎉1 px⟩
}

# •Out¨⟨11‿20,10‿22,12‿20,"7"⟩Parts⟨"7-8","6-9,8","1-4,6","5-7,6,2","9-2,4","3-1","8-3"⟩
•Out¨⟨47‿30,29‿59,56‿35,"2026"⟩Parts i

•Out "timed (1000 runs, both parts)"
•Show 1000 ⟨47‿30,29‿59,56‿35,"2026"⟩⊸Parts•_timed i
