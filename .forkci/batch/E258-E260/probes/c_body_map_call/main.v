fn many() ?[]int {
	return none
}

const x = many() or { [1, 2].map(it * 2) }

fn main() {
	println(x)
}
