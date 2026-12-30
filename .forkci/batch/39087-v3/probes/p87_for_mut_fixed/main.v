fn main() {
	mut grid := [[1, 2]!, [3, 4]!]
	for mut row in grid {
		row[0] = 0
		println(row.str())
		println(row)
		println((row).str())
	}
}
