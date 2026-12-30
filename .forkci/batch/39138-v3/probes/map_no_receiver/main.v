fn wrap[T](x T) []T {
	return [x]
}

fn keep(list []string) []string {
	return list
}

fn show[T](x T, items []T) {
	println([1, 2].map(wrap(x).str()))
	a := items.map(wrap(it).str())
	println(a)
	println(keep(items.map(wrap(x).str() + it.str())))
	println(items.map(wrap(x).map(it.str())))
	println(items.map(wrap(x).map(it.str()).join('+')))
}

fn main() {
	show(1, [1, 2])
}
