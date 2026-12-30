fn main() {
	mut rows := [[1, 2], [3]]
	for mut row in rows {
		row << 9
		println((row).str())
	}
}
