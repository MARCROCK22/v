fn flag() ?bool {
	return none
}

fn main() {
	x := !(flag() or { false })
	println(x)
}
