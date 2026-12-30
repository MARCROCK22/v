fn same[T](x T) T {
	return x
}

fn show[T](list []T) string {
	return same(list)[1..].map('${it}').join('-')
}

fn main() {
	println(show([1, 2, 3]))
	println(show(['a', 'b']))
}
