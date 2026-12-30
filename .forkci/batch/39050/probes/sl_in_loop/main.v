fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	for x in same(a)[0..1] {
		println(x)
	}
	for x in same(a)[0..2].reverse() {
		println(x)
	}
}
