fn both[T](l []T, x T) string {
	_ = x
	return '${T.name} ${l.len}'
}

fn run[T](o ?T, l []?T) {
	if o != none {
		println(both(l, o))
	}
}

fn main() {
	run(?int(3), [?int(3), none])
}
