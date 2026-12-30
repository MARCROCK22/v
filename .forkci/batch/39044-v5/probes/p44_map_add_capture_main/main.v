fn main() {
	mut a := [1, 2]
	for mut x in a {
		f := fn [x] () []int {
			return [10].map(it + x)
		}
		println(f())
		g := fn [mut x] () []int {
			x++
			return [10].map(it + x)
		}
		println(g())
	}
}
