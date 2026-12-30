struct S {
	n int
}

fn main() {
	a := 7
	b := 2
	s := S{
		n: 5
	}
	println(s.n - -s.n)
	println(a * b)
}
