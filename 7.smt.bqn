P←(¬-˜⊢×·+`»⊸>)⊸⊔

i←•FLines "input/7.txt"

Parts←{
	vars←•HashMap˜⟨⟩
	Var←vars.Get⎊{v⊣𝕩 vars.Set v←real$˜¨⟨𝕩∾"_x", 𝕩∾"_y"⟩}

	Sat ∧´∾{
		𝕊 u‿·‿·‿e: u Var⊸=•ParseFloat¨','⊸≠⊸P e ;
		𝕊 u‿·‿d‿·‿a: u Var⊸= a Var⊸+(•ParseFloat'+'⊸≠/⊢)¨','⊸≠⊸P d ;
		𝕊 u‿·‿·‿a‿·‿b: (2×Var u)=a+○Var b
	}∘(' '⊸≠⊸P)¨𝕩

	((⊣∾","∾⊢)○•Fmt´·FindToBQN¨Var)¨"SHOVEL"‿"X"
}

•Out¨Parts i
