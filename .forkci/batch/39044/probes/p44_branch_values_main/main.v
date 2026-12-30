fn main() {
	mut a := [1, 2]
	for mut x in a {
		y := if x > 1 { x } else { 0 }
		z := match true {
			x > 1 { 7 }
			else { x }
		}
		x += 10
		println([y, z])
	}
}
