fn first[U](t thread U) U {
	return t.wait()
}

fn same[U](x U) U {
	return x
}

fn pair[U](x U) []U {
	return [x, x]
}

fn main() {
	a := spawn same(1)
	b := spawn same('s')
	println(first(a))
	println(first(b))
}
