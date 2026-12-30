fn main() {
	a := [1, 2]
	b := [10, 20]
	c := [100, 200]
	values := [
		a[0]
			+ b[a[0]]
			+ c[1]
			+ 1
	]
	println(values)
}
