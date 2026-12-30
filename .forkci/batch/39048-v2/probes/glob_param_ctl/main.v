import boxes

struct Local {
	size int
	name string
	words []string
}

fn read(mine Local) int {
	return boxes.Box{}.n + mine.size
}

fn main() {
	println(read(Local{ size: 99 }))
}
