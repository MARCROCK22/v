fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn run[T](o ?T, l []?T) {
	if o != none {
		println(both(o, l[0..1]))
	}
}

fn main() {
	run(?int(3), [?int(1), none])
}
