fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(a)[0..1].len)
	println(same(a)[0..2].first())
	println(same(a)[0..2].last())
}
