import boxes

struct Local {
	size int
	name string
	words []string
}

struct Level {
	level int
}

fn main() {
	mine := Local{ size: 99 }
	println(boxes.Box{}.n)
	println(mine.size)
}
