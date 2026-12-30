fn both[T](x T, l []T) string {
	_ = x
	return '${T.name} ${l.len}'
}

fn run[T](o ?T, l []?T) {
	if o != none {
		println(both[?T](o, l))
	}
}

fn main() {
	run(?int(3), [?int(3), none])
}
