fn many() ?[]int {
	return none
}

const x = many() or { [1, 2, 3].filter(it > 1) }

fn main() {
	println(x)
}
