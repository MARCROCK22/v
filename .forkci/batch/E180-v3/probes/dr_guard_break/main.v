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
	for {
		if o == none {
			break
		}
		println(show(x))
		break
	}
	println(show(o.size))
}

fn main() {
	run(1, ?Doc(Doc{4, 'a'}))
}
