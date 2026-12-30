type Names = []string

fn (n Names) shown() string {
	return n.join('+')
}

fn same[T](x T) T {
	return x
}

fn main() {
	a := Names(['a', 'b'])
	println(same(a).shown())
	println(same(a)[0..1].join('-'))
}
