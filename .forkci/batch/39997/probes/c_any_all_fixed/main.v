fn main() {
	a := [10, 20]!
	println(a.any(it > 15))
	println(a.all(it > 15))
}
