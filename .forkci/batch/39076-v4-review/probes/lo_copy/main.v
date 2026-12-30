fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn run[T](o ?T, l []?T) {
	c := l.clone()
	if o != none {
		println(both(o, c))
	}
}

fn main() {
	run(?int(3), [?int(1), none])
}
