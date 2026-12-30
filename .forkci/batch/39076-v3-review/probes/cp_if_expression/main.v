fn same[T](a T, b T) string {
	_ = a
	_ = b
	return T.name
}

fn run[T](o ?T, p ?T, c bool) {
	if o != none {
		println(same(o, if c { p } else { ?T(none) }))
	}
}

fn main() {
	run(?int(3), ?int(4), true)
}
