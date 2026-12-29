fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

fn opt[T](x T) ?T {
	return same(x)
}

fn show[T](x T) {
	println(opt(x) or { x })
	println(need((opt(x) or { x }).str()))
	if v := opt(x) {
		println(v)
	}
}

fn main() {
	show('s')
	show(1.5)
}
