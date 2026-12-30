import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	mine := &Local{ size: 99 }
	println(boxes.Box{}.n)
	println(mine.size)
}
