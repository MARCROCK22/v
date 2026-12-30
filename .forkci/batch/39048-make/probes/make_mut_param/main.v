import boxes

struct Local {
	mut:
	size int
	name string
	words []string
}

fn read(mut sizes Local) int {
	sizes.size++
	return boxes.Box{}.n + sizes.size
}

fn main() {
	mut l := Local{ size: 99 }
	println(read(mut l))
}
