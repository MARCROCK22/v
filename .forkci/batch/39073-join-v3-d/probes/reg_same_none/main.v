fn same[T](a T, b T) string {
	_ = a
	_ = b
	return T.name
}

fn run[T](a ?T) {
	if a != none {
		println(same(a, none))
	}
}

fn main() {
	run(?int(3))
}
