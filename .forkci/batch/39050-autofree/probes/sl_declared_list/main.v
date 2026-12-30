fn same[T](x T) T {
	return x
}

fn listed[T](x T) []T {
	return [x]
}

fn main() {
	println(listed('a')[0..].join('-'))
	println(listed(3)[0..].len)
}
