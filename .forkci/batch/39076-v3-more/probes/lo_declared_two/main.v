fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn run[T](o ?T) {
	l, n := []?T{len: 2}, 1
	if o != none {
		println(both(o, l))
	}
	println(n)
}

fn main() {
	run(?int(3))
}
