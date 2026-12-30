fn yes() bool {
	return true
}



fn main() {
	x := if yes() { ['a', 'b'] } else { ['c'] }
	println(x)
}
