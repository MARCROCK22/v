fn yes() bool {
	return true
}



fn main() {
	x := if yes() { {'a': 1} } else { {'b': 2} }
	println(x)
}
