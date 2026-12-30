fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn make[T](n int) []?T {
	return []?T{len: n}
}

fn run[T](o ?T) {
	l := make[T](2)
	if o != none {
		println(both(o, l))
	}
}

fn main() {
	run(?int(3))
}
