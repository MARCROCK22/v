fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	$if T is int {
		println(wrap(x).str())
	} $else $if T is string {
		println(same(x).str())
	} $else {
		println(wrap(x).len)
	}
}

fn main() {
	show(1)
	show('a')
	show(1.5)
}
