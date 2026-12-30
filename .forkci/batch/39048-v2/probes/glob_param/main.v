import boxes

struct Local {
	size int
	name string
	words []string
}

fn read(glob Local) int {
	return boxes.Box{}.n + glob.size
}

fn main() {
	println(read(Local{ size: 99 }))
}
