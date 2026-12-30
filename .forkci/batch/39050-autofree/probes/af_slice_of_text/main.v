fn same[T](x T) T {
	return x
}

fn show[T](x T) string {
	return same(x.str())[0..1].to_upper()
}

fn main() {
	println(show('abc'))
	println(show(12))
}
