fn main() {
	a := [1]
	b := [10, 20]
	c := [100, 200, 300]
	x := if a[0] == 1 {
		b[0]
			+ b[1]
			- a[0]
	} else {
		-b[0]
	}
	println(x)
}
