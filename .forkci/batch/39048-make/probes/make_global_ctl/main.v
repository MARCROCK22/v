import boxes

struct Local {
	size int
	name string
	words []string
}

__global mine = Local{ size: 99 }

fn main() {
	println(boxes.Box{}.n)
	println(mine.size)
}
