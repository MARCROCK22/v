fn joined[T](t thread []T, x T) []T {
	mut r := t.wait()
	r << x
	return r
}

fn pair[U](x U) []U {
	return [x, x]
}

fn main() {
	println(joined(spawn pair(4), 5))
	println(joined[string](spawn pair('s'), 't'))
}
