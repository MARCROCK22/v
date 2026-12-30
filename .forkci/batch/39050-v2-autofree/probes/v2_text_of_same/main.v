fn same[T](x T) T {
	return x
}

fn main() {
	println('${same('hello')[1..3]}')
}
