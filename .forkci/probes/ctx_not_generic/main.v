fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

fn main() {
	println(same('s'))
	println(same(1.5))
	println(need(same(1.5).str()))
	println(need('${same(7)}'))
	eprintln(same(2.5))
}
