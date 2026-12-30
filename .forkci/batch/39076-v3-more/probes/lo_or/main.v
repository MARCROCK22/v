fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn find[T](l []?T) ?[]?T {
	if l.len == 0 {
		return none
	}
	return l
}

fn run[T](o ?T, l []?T) {
	if o != none {
		println(both(o, find(l) or { return }))
	}
}

fn main() {
	run(?int(3), [?int(1), none])
}
