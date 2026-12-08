i←•FLines "input/8.txt"

Part←{
	i‿s‿l←(¬∨`⌾⌽)∘=⟜' '⊸/¨𝕩
	s‿l↩•ParseFloat¨s‿l
	{ 𝕩<≠i? 𝕩⊑i; 𝕊(2×n)-2+𝕩-(≠i)+2÷˜n×¯1+n←⌊2÷˜1+√1+8×r←𝕩-≠i }¨(𝕨⊣0)+¯1+s+↕l
}

Part1←0⊸Part
Part2←100000000000000⊸Part

•Out Part1 i
•Out Part2 i
