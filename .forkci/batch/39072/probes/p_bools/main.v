fn main() {
	mut a := [4, 5, 6]
	println(a.contains(5) && a.any(it > 5) && !a.all(it > 5))
}
