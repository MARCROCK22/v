fn letter() ?rune {
	return none
}

const x = letter() or { `é` }

fn main() {
	println(x)
}
