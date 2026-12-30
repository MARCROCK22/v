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
	if mine := get() {
		println(boxes.Box{}.n + mine.size)
	}
}
