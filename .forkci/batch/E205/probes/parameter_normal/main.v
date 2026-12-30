fn first[T](t thread []T) T {
	return t.wait()[0]
}

fn pair[U](x U) []U {
	return [x, x]
}

fn main() {
	t := spawn pair(4)
	println(first(t))
	k := spawn pair('s')
	println(first(k))
}
