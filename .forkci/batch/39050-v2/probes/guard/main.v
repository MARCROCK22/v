fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	if x := same(a)[7] {
		println(x)
	} else {
		println('none')
	}
	if x := same(a)[0] {
		println(x)
	}
}
