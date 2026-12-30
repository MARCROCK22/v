import boxes

struct Local {
	size int
	name string
	words []string
}

fn (sizes Local) read() int {
	return boxes.Box{}.n + sizes.size
}

fn main() {
	println(Local{ size: 99 }.read())
}
