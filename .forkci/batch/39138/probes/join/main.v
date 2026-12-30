fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(x.str()).join('-'))
	println(same(x.str()).to_upper())
	println(same(x.str()).split('b'))
}

fn main() {
	show(1)
	show('abc')
}
