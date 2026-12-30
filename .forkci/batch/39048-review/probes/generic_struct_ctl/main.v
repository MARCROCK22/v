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
	b := boxes.Box[string]{
		v: 'x'
	}
	c := boxes.Box[int]{}
	println('${b.v} ${b.n} ${b.w} ${c.n}')
	println(zz.size)
}
