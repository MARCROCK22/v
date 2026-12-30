fn main() {
	a := [1]
	b := [10, 20]
	c := [100, 200, 300]
	x := 5
	values := [
		x
			- b[0]
			- a[0]
			- x
	]
	println(values)
}
