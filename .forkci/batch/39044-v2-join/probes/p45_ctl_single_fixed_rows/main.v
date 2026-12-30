fn main() {
	mut grid := [[1, 2]!, [3, 4]!]
	for mut row in grid {
		old := row
		row[0] = 9
		println(old)
		println(row)
	}
}
