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
	f := fn (n int) int {
		return n * 2
	}
	println(f(same(o.size)))
	println(x)
}

fn main() {
	run(1, ?Doc(Doc{4, 'a'}))
}
