struct S {
	a int
	b int
}

fn main() {
	values := [S{1, 2}, S{3, 4}].map(it.b)
	println(values)
}
