fn main() {
	mut a := [4, 5, 6]
	println(a.repeat(2)[5] + 1)
	println(a.repeat(2).last() + 1)
}
