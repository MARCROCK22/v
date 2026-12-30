fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn check[T](x T) !T {
	return x
}

fn show[T](x T) ! {
	println(check(x)!.str())
	println(wrap(check(x)!).str())
}

fn main() {
	show(1)!
	show('a')!
}
