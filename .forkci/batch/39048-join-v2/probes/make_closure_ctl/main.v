import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	mine := Local{ size: 99 }
	f := fn [mine] () int {
		return boxes.Box{}.n + mine.size
	}
	println(f())
}
