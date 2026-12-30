struct P {
	a int
	b string
}

struct Grid[T] {
	cells []T
}

fn (g Grid[T]) [] (i int) T {
	return g.cells[i]
}

struct Host {
	grid Grid[int]
}

fn main() {
	h := Host{
		grid: Grid[int]{
			cells: [4, 5]
		}
	}
	i := 1
	$for field in P.fields {
		println(field.name)
		println(h.grid[i])
	}
}
