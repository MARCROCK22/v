fn main() {
	mut rows := [[1, 2], [3]]
	for mut row in rows {
		row << 9
		println(row.str())
		println(row)
	}
	mut m := {
		'k': [1.5]
	}
	for _, mut v in m {
		println(v.str())
	}
	mut grid := [[1, 2]!, [3, 4]!]
	for mut row in grid {
		row[0] = 0
		println(row.str())
		println(row)
	}
}
