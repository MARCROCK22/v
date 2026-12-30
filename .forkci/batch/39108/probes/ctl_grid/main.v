struct Vec {
	mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn (a Vec) - (b Vec) Vec {
	return Vec{a.x - b.x}
}

fn (a Vec) * (b Vec) Vec {
	return Vec{a.x * b.x}
}

struct Grid {
	mut:
	cells []int
}

fn (g Grid) [] (i int) int {
	return g.cells[i]
}

fn (mut g Grid) []= (i int, v int) {
	g.cells[i] = v
}

fn main() {
	mut g := Grid{
		cells: [1, 2]
	}
	g[0] += 5
	println(g[0])
}
