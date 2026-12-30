fn twice(n int, m int) int {
	return n + m
}

fn main() {
	a := [1, 2]
	b := [10, 20]
	c := [100, 200]
	values := [
		twice(a[0],
			2)
			+ b[0]
			+ 1
		-1
	]
	println(values)
}
