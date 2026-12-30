struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

struct Grid {
mut:
	v []Vec
}

fn (g Grid) [] (i int) Vec {
	return g.v[i]
}

fn (mut g Grid) []= (i int, v Vec) {
	g.v[i] = v
}

fn main() {
	mut o := ?Grid(Grid{[Vec{1}]})
	if o != none {
		o[0] += Vec{10}
		println(o[0].x)
	}
}
