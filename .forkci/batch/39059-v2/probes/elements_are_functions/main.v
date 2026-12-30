struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...fn (int) T) string {
	return '${T.name} ${list[0](3)}'
}

fn double(n int) int {
	return n * 2
}

fn text(n int) string {
	return 't${n}'
}

fn main() {
	r := Receiver{}
	println(r.show(double))
	println(r.show(text, text))
}
