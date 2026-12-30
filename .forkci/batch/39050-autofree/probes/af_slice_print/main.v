fn wrap[T](x T) []T {
	return [x, x]
}

fn show[T](x T)  {
	println(wrap(x)[..1].str())
}

fn main() {
	show(1)
	show('a')
}
