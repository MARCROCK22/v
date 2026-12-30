fn same[T](v T) T {
	return v
}

fn main() {
	mut all := [[4, 5]]
	for mut a in all {
		f := fn [a] () int {
			mut t := 0
			for v in a {
				t += v
			}
			return t
		}
		println(f())
	}
}
