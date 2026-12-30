fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(a).filter(it != 'b').last())
}
