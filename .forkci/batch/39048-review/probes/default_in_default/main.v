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
	println('${b.i.n} ${b.i.s} ${b.j.n} ${b.j.s} ${b.k[0].n}')
	println(sizes.size)
}
