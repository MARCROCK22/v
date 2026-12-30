fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	x := same(a).clone().last()
	println(x)
}
