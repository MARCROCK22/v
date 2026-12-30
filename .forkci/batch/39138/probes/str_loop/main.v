fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	for i in 0 .. 2 {
		println(wrap(x).str())
		println(wrap(i).str())
	}
}

fn main() {
	show(1)
}
