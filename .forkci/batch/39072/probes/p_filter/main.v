fn main() {
	mut a := [4, 5, 6]
	println(a.filter(it > 4)[0] + 1)
	println(a.filter(it > 4).first() + 1)
	println(a.filter(it > 4).map(it + 1))
}
