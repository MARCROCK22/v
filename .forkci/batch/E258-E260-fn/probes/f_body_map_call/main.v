fn many() ?[]int {
	return none
}

fn main() {
	x := many() or { [1, 2].map(it * 2) }
	println(x)
}
