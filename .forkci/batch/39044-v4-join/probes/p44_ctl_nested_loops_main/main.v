fn main() {
	mut rows := [[1, 2], [3]]
	for mut row in rows {
		for mut v in row {
			v *= 2
			println(v + 1)
		}
		row << 0
		println(row.len)
		println(row[0] + 1)
		println(row.map(it + 1))
		println(row)
	}
	println(rows)
}
