fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](xs ...T) {
	println(wrap(xs[0]).str())
	println(same(xs.len).str())
}

fn main() {
	show(1, 2)
	show('a')
}
