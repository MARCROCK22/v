fn sum(a int, b int) int {
	return a
		+ b
		- 1
}

fn main() {
	a := 7
	b := 8
	x := a
		+ b
		- 1
	mut y := 0
	y = a
		- b
	println(x)
	println(y)
	println(sum(a, b))
}
