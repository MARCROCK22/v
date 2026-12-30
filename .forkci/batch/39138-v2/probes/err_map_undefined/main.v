fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println([1].map(wrap(missing).len + it))
	println(x)
}

fn main() {
	show(1)
}
