import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	mut sizes := Local{ size: 98 }
	sizes = Local{ size: sizes.size + 1 }
	println(boxes.Box{}.n)
	println(sizes.size)
}
