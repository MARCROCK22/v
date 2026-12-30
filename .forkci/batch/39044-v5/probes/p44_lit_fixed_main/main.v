fn main() {
	mut a := [1, 2]
	for mut x in a {
		f := [x, x]!
		println(f)
	}
}
