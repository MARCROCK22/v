fn main() {
	mut rows := [[1, 2], [3]]
	for mut row in rows {
		sum := fn [row] () int {
			mut t := 0
			for v in row {
				t += v
			}
			return t + row.len
		}
		println(sum())
	}
	mut maps := [{
		'k': 5
	}]
	for mut m in maps {
		f := fn [m] () int {
			return m['k'] + m.len
		}
		println(f())
	}
}
