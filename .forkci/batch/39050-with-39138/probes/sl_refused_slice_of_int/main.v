fn same[T](x T) T {
	return x
}

fn main() {
	println(same(5)[0..1].len)
}
