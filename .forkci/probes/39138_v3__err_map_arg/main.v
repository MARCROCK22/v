fn same[T](x T) T {
	return x
}

fn needs_text(s string) string {
	return s
}

fn show[T](x T) {
	println([1, 2].map(needs_text(same(x))).join('-'))
}

fn main() {
	show(7)
}
