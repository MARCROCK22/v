fn main() {
	mut a := [1, 2]
	for mut x in a {
		y := if x > 1 { x } else { 0 }
		x += 10
		println(y)
	}
}
