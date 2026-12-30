fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	f := fn [a] () string {
		return same(a)[7] or { 'none' }
	}
	println(f())
}
