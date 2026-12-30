fn main() {
	mut a := [1, 2]
	for mut x in a {
		println([1, 2].filter(it == x))
		println([1, 2].any(it > x))
		println([1, 5].count(it > x))
	}
}
