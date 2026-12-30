fn same[T](x T) T {
	return x
}

fn main() {
	s := 'hello'
	x := if s.len > 1 { same(s)[0..2] } else { 'z' }
	println(x.to_upper())
}
