fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	f := fn (y int) string {
		return wrap(y).str() + same(y).str()
	}
	println(f(3))
	println(wrap(x).len)
}

fn main() {
	show(1)
}
