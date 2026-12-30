fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(x).map(it.str()))
	println(wrap(x).map(it.str()).join('+'))
	println(wrap(x).filter(it == x).len)
}

fn main() {
	show(1)
	show('a')
}
