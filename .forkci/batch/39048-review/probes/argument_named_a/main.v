import boxes

struct Local {
	size  int
	name  string
	words []string
}

fn main() {
	a := Local{
		size: 99
		name: 'local'
	}
	println(boxes.Box{}.n)
	println(a.size)
}
