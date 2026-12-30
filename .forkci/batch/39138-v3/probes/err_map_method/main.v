fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println([1, 2].map(same(x).nothing()).join('-'))
}

fn main() {
	show('a')
}
