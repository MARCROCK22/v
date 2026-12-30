fn main() {
	mut a := [1, 2]
	for mut x in a {
		z := match true {
			x > 1 { 7 }
			else { x }
		}
		w := match true {
			x > 1 { x }
			else { 8 }
		}
		x += 10
		println(z)
		println(w)
		println(z + w)
	}
}
