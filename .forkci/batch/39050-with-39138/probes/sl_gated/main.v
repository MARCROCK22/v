fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(a)#[-1..].join('-'))
	println(same(a)#[0..9].join('-'))
}
