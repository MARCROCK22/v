fn same[T](x T) T {
	return x
}

fn main() {
	names := ['a', 'b', 'c']
	all := {
		'k': names
	}
	println(same(all)['k'][7] or { 'none' })
}
