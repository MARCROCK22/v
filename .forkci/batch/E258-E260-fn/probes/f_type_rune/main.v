fn letter() ?rune {
	return none
}

fn main() {
	x := letter() or { `é` }
	println(x)
}
