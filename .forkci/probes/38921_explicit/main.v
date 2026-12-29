fn same[T](x T) T {
	return x
}

fn print_it[T](x T) {
	println(same[T](x))
}

fn main() {
	print_it('s')
	print_it(1.5)
}
