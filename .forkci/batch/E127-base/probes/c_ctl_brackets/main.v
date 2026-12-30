struct S {
	n int
	m int
}

fn add(a int, b int) int {
	return a + b
}

fn main() {
	a := 7
	list := [1, 2, 3, 4, 5, 6, 7, 8]
	x := (a
		+ 2)
	y := add(a
		- 2, 3)
	z := list[a
		- 2]
	s := S{
		n: a
			- 4
		m: 1
	}
	println(x)
	println(y)
	println(z)
	println(s.n + s.m)
}
