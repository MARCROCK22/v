fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn make[T](n int) []?T {
	return []?T{len: n}
}

fn run[T](o ?T) {
	if o != none {
		println(both(o, make[T](2)))
	}
}

fn main() {
	run(?int(3))
}
