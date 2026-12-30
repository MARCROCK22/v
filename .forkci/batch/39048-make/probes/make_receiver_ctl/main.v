import boxes

struct Local {
	size int
	name string
	words []string
}

fn (mine Local) read() int {
	return boxes.Box{}.n + mine.size
}

fn main() {
	println(Local{ size: 99 }.read())
}
