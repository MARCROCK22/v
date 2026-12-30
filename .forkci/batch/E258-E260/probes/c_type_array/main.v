fn many() ?[]string {
	return none
}

const x = many() or { ['a', 'b'] }

fn main() {
	println(x)
}
