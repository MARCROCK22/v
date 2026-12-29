fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

fn show[T](x T) {
	println(same(x) == x)
	println(need((same(x) == x).str()))
	println('${same(x) == x} ${same(x)}')
}

fn main() {
	show('s')
	show(1.5)
}
