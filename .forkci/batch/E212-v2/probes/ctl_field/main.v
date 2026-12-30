struct S {
	a int
	b int
}

fn main() {
	i := 2
	values := [S{ a: i -1 }].map(it.a)
	println(values)
}
