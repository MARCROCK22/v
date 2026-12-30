fn first[T](t thread []T) T {
	return t.wait()[0]
}

fn pair[T](x T) []T {
	return [x, x]
}

fn main() {
	t := spawn pair(1)
	println(first(t))
	u := spawn pair('s')
	println(first(u))
}
