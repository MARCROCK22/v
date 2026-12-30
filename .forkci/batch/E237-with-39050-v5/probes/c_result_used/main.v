fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn main() {
	list := [up]
	text := same(list)[0]('x') + same(list)[0]('y')
	println(text.len)
	if same(list)[0]('a') == 'A' {
		println('yes')
	}
}
