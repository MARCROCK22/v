fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(x).clone().str())
	println(wrap(x).reverse().str())
	println(wrap(x).repeat(2).str())
	println(wrap(x).first().str())
	println(wrap(x)[0].str())
}

fn main() {
	show(1)
	show('a')
}
