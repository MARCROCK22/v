fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](mut x []T) {
	x << x[0]
	println(same(x).str())
	println(wrap(x).str())
}

fn main() {
	mut a := [1]
	show(mut a)
}
