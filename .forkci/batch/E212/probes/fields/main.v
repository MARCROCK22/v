struct S {
	a int
	b int
}

fn main() {
	s := S{
		a: 1
		b: 2
	}
	values := [s.a s.b -s.a]
	println(values)
}
