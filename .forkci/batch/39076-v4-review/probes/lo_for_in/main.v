fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn run[T](o ?T, lists [][]?T) {
	for l in lists {
		if o != none {
			println(both(o, l))
		}
	}
}

fn main() {
	run(?int(3), [[?int(1), none], [?int(2)]])
}
