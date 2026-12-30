import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	mut mine := Local{ size: 98 }
	mine = Local{ size: mine.size + 1 }
	println(boxes.Box{}.n)
	println(mine.size)
}
