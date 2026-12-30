import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	for sizes in [Local{ size: 10 }, Local{ size: 20 }] {
		println(boxes.Box{}.n + sizes.size)
	}
}
