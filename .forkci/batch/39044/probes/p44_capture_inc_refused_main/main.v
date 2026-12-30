fn main() {
	mut a := [1, 2]
	for mut x in a {
		f := fn [x] () int {
			x++
			return 1
		}
		println(f())
	}
}
