import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	sizes := Local{ size: 99 }
	f := fn [sizes] () int {
		return boxes.Box{}.n + sizes.size
	}
	println(f())
}
