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
	if o == none {
		return
	}
	m := {
		'a': 8
	}
	println(m[same(o.name)])
	println(x)
}

fn main() {
	run(1, ?Doc(Doc{4, 'a'}))
}
