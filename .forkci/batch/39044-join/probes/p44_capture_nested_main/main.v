fn main() {
	mut a := [1, 2]
	for mut x in a {
		f := fn [x] () int {
			g := fn [x] () int {
				return x + 1
			}
			return g() + x
		}
		println(f())
		h := fn [mut x] () int {
			x += 1
			g := fn [x] () int {
				return x + 1
			}
			return g()
		}
		println(h())
	}
}
