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
	println(show(x.filter(it > 1)))
	if o != none {
		println(show(o.size))
	}
}

fn main() {
	run([1, 2, 3], ?Doc(Doc{4, 'a'}))
}
