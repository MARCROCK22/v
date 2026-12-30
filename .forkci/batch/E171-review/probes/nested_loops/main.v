const size = 2

struct Box[T] {
	value T
}

const rows = 3

struct Grid[T] {
	cells [rows][size]Box[T]
}

fn main() {
	a := [rows][size]Box[int]{init: [size]Box[int]{init: Box[int]{index + 5}}}
	mut lines := 0
	mut cells := 0
	for line in a {
		lines++
		for b in line {
			cells += b.value
		}
	}
	println(a.len)
	println(a[0].len)
	println(lines)
	println(cells)
	g := Grid[int]{
		cells: a
	}
	mut seen := 0
	for line in g.cells {
		for _ in line {
			seen++
		}
	}
	println(seen)
	println(g.cells[2][1].value)
}
