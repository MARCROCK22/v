fn wrap[T](x T) []T {
	return [x, x]
}

fn show[T](x &T) string {
	return wrap(x)[..1].str() + x.str()
}

fn main() {
	n := 1
	println(show(&n).len > 0)
}
