struct Holder {
	grid [2][2]int
}

struct RowHolder {
	row [2]int
}

fn main() {
	grid := [[1, 2]!, [3, 4]!, [1, 2]!]!
	println(grid.index([3, 4]!))
	println(grid.last_index([1, 2]!))
	println(grid.contains([3, 4]!))
	println(grid.contains([5, 6]!))
	println(grid[1].index(4))

	h := Holder{
		grid: [[10, 20]!, [30, 40]!]!
	}
	rh := RowHolder{
		row: [30, 40]!
	}
	println(h.grid.index([30, 40]!))
	println(h.grid.index(rh.row))
	println(h.grid.contains(rh.row))
	println(h.grid[1].index(40))

	sgrid := [['a', 'b']!, ['c', 'd']!]!
	println(sgrid.index(['c', 'd']!))
	println(sgrid.contains(['c', 'd']!))
}
