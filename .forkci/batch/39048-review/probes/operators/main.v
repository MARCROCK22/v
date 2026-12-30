import boxes

struct Local {
	size  int
	name  string
	words []string
}

fn main() {
	sizes := Local{
		size: 99
		name: 'local'
	}
	b := boxes.Box{}
	println('${b.n} ${b.b} ${b.s} ${b.l} ${b.m}')
	println(sizes.size)
}
