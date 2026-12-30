fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	r := match wrap(x).str() {
		'[1]' { 'one' }
		else { 'other' }
	}
	println(r)
}

fn main() {
	show(1)
	show(2)
}
