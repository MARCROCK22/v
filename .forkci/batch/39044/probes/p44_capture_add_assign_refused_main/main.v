fn main() {
	mut a := [1, 2]
	for mut x in a {
		f := fn [x] () int {
			x += 3
			return 1
		}
		println(f())
	}
}
