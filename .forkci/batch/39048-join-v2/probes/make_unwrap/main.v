import boxes

struct Local {
	size int
	name string
	words []string
}

fn get() ?Local {
	return Local{ size: 99 }
}

fn main() {
	if sizes := get() {
		println(boxes.Box{}.n + sizes.size)
	}
}
