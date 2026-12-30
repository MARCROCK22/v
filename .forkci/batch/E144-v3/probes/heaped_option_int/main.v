struct Ref {
	p &?int
}

fn next(x ?int) (int, Ref) {
	a := x
	r := Ref{&a}
	if a != none {
		return a + 1, r
	}
	return 0, r
}

fn main() {
	n, _ := next(4)
	println(n)
}
