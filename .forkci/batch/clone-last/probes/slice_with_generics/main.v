fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(1))
	println(a[0..2].clone().last())
}
