fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	y := wrap(x)
	println(y.str())
	z := same(x)
	println(z.str())
	println(x.str())
}

fn main() {
	show(1)
	show('a')
}
