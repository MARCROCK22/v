fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T, n int) string {
	if n == 0 {
		return wrap(x).str()
	}
	return show(x, n - 1) + same(x).str()
}

fn main() {
	println(show(1, 2))
}
