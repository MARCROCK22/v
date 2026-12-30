import boxes

struct Local {
	size int
	name string
	words []string
}

const sizes = Local{ size: 99 }

fn main() {
	println(boxes.Box{}.n)
	println(sizes.size)
}
