fn many() ?[]int {
	return none
}

fn main() {
	x := many() or { [1, 2, 3].filter(it > 1) }
	println(x)
}
