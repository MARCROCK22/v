fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(same(x))
}

fn main() {
	show(2)
	show('s')
}
