fn same[T](a T, b T) string {
	_ = a
	_ = b
	return T.name
}

fn pair[A, B](a A, b B) string {
	return '${A.name} ${B.name}'
}

fn run[T](o ?T, p ?string) {
	if o != none && p != none {
		println(pair(o, p))
		println(same(o, o))
	}
}

fn plain(o ?int, p ?string) {
	if o != none && p != none {
		println(pair(o, p))
		println(same(o, o))
	}
}

fn main() {
	run(?int(3), ?string('a'))
	plain(?int(3), ?string('a'))
}
