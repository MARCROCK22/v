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
	$for f in T.fields {
		if o != none {
			println(show(o.size))
		}
		println(f.name)
	}
	println(x.name)
}

fn main() {
	run(Doc{1, 'b'}, ?Doc(Doc{4, 'a'}))
}
