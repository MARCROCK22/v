fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	mut b := same(a).clone()
	println(b.pop())
	println(same(a).clone().len)
}
