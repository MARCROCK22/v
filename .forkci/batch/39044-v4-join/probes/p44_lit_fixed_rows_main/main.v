fn main() {
	mut grid := [[1, 2]!, [3, 4]!]
	for mut row in grid {
		list := [row]
		both := [row, row]!
		row[0] = 9
		println(list)
		println(both)
	}
	println(grid)
}
