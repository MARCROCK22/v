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
	n := if o == none { 0 } else { 1 }
	println(n)
	println(show(o.size))
	println(x)
}

fn main() {
	run(1, ?Doc(Doc{4, 'a'}))
}
