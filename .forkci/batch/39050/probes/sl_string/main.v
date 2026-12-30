fn same[T](x T) T {
	return x
}

fn main() {
	println(same('hello')[1..3].to_upper())
	println(same('hello')[1..].len)
	println(same('hello')[1..3].contains('e'))
}
