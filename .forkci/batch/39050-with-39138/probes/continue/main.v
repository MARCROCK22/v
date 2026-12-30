fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	for i in 0 .. 4 {
		x := same(a)[i] or { continue }
		println(x)
	}
	println('end')
}
