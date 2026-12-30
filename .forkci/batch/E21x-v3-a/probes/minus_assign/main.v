fn main() {
	a := 7
	b := 2
	mut x := 1
	x = a - -b
	println(x)
	x += a - -b
	println(x)
	x -= -b
	println(x)
}
