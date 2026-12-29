fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

fn show[T](x T) {
	println(if same(x) == x { 'yes' } else { 'no' })
	s := if same(x) == x { need('a') } else { need('b') }
	println(s)
}

fn main() {
	show('s')
	show(1.5)
	show(7)
}
