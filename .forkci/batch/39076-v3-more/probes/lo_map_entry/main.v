fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn run[T](o ?T, m map[string][]?T) {
	if o != none {
		println(both(o, m['a']))
	}
}

fn main() {
	run(?int(3), {
		'a': [?int(1), none]
	})
}
