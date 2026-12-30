fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	$if T is string {
		println(same(x).str())
	} $else {
		println(wrap(x).len.str())
	}
}

fn main() {
	show(1)
	show('a')
}
