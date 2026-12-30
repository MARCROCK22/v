import boxes

struct Local {
	size int
	name string
	words []string
}

fn read(sizes Local) int {
	return boxes.Box{}.n + sizes.size
}

fn main() {
	println(read(Local{ size: 99 }))
}
