import boxes

struct Local {
	mut:
	size int
	name string
	words []string
}

fn read(mut mine Local) int {
	mine.size++
	return boxes.Box{}.n + mine.size
}

fn main() {
	mut l := Local{ size: 99 }
	println(read(mut l))
}
