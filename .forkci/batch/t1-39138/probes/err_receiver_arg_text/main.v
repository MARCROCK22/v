fn zero[T]() T {
	return T{}
}

fn needs_text(s string) string {
	return s
}

fn show[T](x T) {
	text := needs_text(zero[T]())
	println(text.to_upper())
	println(x)
}

fn main() {
	show(1)
}
