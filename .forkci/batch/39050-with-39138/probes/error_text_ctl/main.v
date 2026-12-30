fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(a[7] or { err.msg() })
}
