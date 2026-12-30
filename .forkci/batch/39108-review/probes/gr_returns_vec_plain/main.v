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
	mut g := Grid{[Vec{1}]}
	g[0] += Vec{10}
	println(g[0].x)
}
