fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(1))
	println(a.clone().last())
}
