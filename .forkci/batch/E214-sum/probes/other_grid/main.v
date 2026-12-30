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
	mut o := ?Grid(Grid{
			cells: [1, 2]
		})
	if o != none {
		o[0] += 5
		println(o[0])
	}
}
