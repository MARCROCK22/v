fn many() ?[]string {
	return none
}

fn main() {
	x := many() or { ['a', 'b'] }
	println(x)
}
