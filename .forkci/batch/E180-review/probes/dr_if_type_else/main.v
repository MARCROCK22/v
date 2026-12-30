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
	$if T is string {
		println(x)
	} $else {
		println(show(o.size))
	}
}

fn main() {
	run(1, ?Doc(Doc{4, 'a'}))
}
