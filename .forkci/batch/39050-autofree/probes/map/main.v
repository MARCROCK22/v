fn same[T](x T) T {
	return x
}

fn main() {
	n := {
		'a': 1
	}
	println(same(n)['b'] or { 0 })
	println(same(n)['a'] or { 0 })
}
