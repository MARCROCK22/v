fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	mut texts := []string{}
	texts << wrap(x).str()
	texts << [same(x).str()]
	println(texts)
	m := {
		'k': wrap(x).str()
	}
	println(m['k'])
}

fn main() {
	show(1)
}
