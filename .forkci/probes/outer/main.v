fn same[T](x T) T {
	return x
}

fn print_it[T](x T) {
	println(same(x))
}

fn main() {
	println(same("s"))
	print_it(1.5)
}
