fn main() {
	mut a := [1, 2]
	for mut x in a {
		println([10].map(it + x))
		println([10].map(|y| y + x))
		println([1, 2].filter(it == x))
	}
}
