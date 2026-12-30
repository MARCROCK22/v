fn main() {
	mut a := [1, 2]
	for mut x in a {
		println([10].map(|y| y + x))
	}
}
