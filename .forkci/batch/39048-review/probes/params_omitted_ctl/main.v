import boxes

struct Local {
	size  int
	name  string
	words []string
}

fn main() {
	zz := Local{
		size: 99
		name: 'local'
	}
	println(boxes.show())
	println(boxes.show(n: 8))
	println(boxes.show(n: zz.size))
	println(zz.size)
}
