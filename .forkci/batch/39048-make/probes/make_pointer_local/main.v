import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	sizes := &Local{ size: 99 }
	println(boxes.Box{}.n)
	println(sizes.size)
}
