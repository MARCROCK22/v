fn find(n int) ?int {
	if n == 3 {
		return none
	}
	return n
}

fn main() {
	a := [1]
	b := [10, 20]
	c := [100, 200, 300]
	x := find(3) or {
		y := b[0]
		y
			- b[1]
			- a[0]
	}
	println(x)
}
