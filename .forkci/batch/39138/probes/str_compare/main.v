fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	if wrap(x).str() == '[1]' {
		println('one')
	} else {
		println('other')
	}
	assert wrap(x).str().len > 2
	println(wrap(x).str() in ['[2]'])
}

fn main() {
	show(1)
	show(2)
}
