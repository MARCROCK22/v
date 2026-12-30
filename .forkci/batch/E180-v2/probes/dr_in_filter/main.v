struct Doc {
	size int
	name string
}

fn show[T](x T) string {
	return '${T.name}: ${x}'
}

fn same[T](x T) T {
	return x
}

fn run[T](x T, o ?Doc) {
	y := x.filter(it > 1 && show(o.size).len > 0)
	println(y.len)
}

fn main() {
	run([1, 2, 3], ?Doc(Doc{4, 'a'}))
}
