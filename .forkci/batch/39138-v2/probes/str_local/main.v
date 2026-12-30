fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	s := wrap(x).str()
	println(s)
	y := x
	t := same(y).str()
	println(t)
}

fn main() {
	show(1)
	show(true)
}
