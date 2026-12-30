fn main() {
	mut a := 5
	a--
	b := -1
	a++
	c := a - -b
	a--
	println(a)
	println(c)
	println(a - -a)
}
