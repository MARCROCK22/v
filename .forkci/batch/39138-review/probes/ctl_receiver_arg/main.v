fn zero[T]() T {
	return T{}
}

fn needs_text(s string) string {
	return s
}

fn show[T](x T) {
	println(needs_text(zero[T]()).to_upper())
	println(x)
}

fn main() {
	show('a')
}
