fn main() {
	mut grid := [[1, 2]!, [3, 4]!]
	for mut row in grid {
		old, n := row, 9
		row[0] = n
		println(old)
		println(row)
	}
}
