type Names = []string

fn same[T](x T) T {
	return x
}

fn main() {
	a := Names(['a', 'b'])
	println(same(a)[7] or { 'none' })
}
