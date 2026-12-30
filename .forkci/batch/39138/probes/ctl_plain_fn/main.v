fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show(x int, s string) {
	println(wrap(x).str())
	println(same(s).str())
	println(wrap(s).join('-'))
	y := x + 1
	println(wrap(y).str())
}

fn main() {
	show(1, 'a')
	z := 3
	println(wrap(z).str())
}
