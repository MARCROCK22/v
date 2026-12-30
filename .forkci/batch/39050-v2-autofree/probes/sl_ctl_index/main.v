fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(a)[0].to_upper())
	println(same('abc')[0].ascii_str())
	println(same({
		'a': 'b'
	})['a'].to_upper())
}
