fn same[T](a T, b T) string {
	_ = a
	_ = b
	return T.name
}

fn count[T](all ...T) string {
	return '${T.name} ${all.len}'
}

fn run[T](a ?T, b ?T) {
	if a != none {
		println(same(a, b))
		println(same(b, a))
		println(count(a, b))
	}
}

fn main() {
	run(?int(3), ?int(4))
}
