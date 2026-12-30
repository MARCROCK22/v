fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn run[T](o ?T) {
	if o != none {
		l := []?T{len: 2}
		println(both(o, l))
	}
}

fn main() {
	run(?int(3))
}
