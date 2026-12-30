struct S {
	a int
	b int
}

fn main() {
	values := [S{ a: 1 } S{ a: 3 }].map(it.a)
	println(values)
}
