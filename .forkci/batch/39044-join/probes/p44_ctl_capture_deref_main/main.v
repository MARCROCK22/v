fn main() {
	mut a := [1, 2]
	for mut x in a {
		f := fn [x] () int {
			return *x
		}
		println(f())
	}
}
