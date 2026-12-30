fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn run[T](o ?T) {
	if o != none {
		println(both(o, [?T(o), none]))
	}
}

fn main() {
	run(?int(3))
}
