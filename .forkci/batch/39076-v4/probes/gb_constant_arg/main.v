fn same[T](a T, b T) string {
	_ = a
	_ = b
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		println(same(o, 5))
		println(same(5, o))
	}
}

fn plain(o ?int) {
	if o != none {
		println(same(o, 5))
		println(same(5, o))
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
