fn main() {
	mut a := [1, 2]
	for mut x in a {
		x *= 10
		println([x])
		println([x, x])
	}
}
