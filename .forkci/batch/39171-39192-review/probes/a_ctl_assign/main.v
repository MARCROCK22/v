fn main() {
	a := [1]
	b := [10, 20]
	c := [100, 200, 300]
	mut x := 1
	x += a[0]
		- b[1]
	mut y := [0]
	y[0] = b[0]
		- c[0]
		- a[0]
	println(x)
	println(y)
}
