fn same[T](x T) T {
	return x
}

fn main() {
	names := ['a', 'b', 'c']
	x := if names.len > 1 { same(names)[0..2] } else { ['z'] }
	println(x.join('-'))
}
