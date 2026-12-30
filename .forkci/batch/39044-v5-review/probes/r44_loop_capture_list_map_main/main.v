fn same[T](v T) T {
	return v
}

fn main() {
	mut all := [[4, 5]]
	for mut a in all {
		f := fn [a] () []int {
			return a.map(it + 1)
		}
		println(f())
	}
}
