fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

struct Lists[T] {
	l []?T
}

fn run[T](o ?T, b Lists[T]) {
	if o != none {
		println(both(o, b.l))
	}
}

fn main() {
	run(?int(3), Lists[int]{
		l: [?int(1), none]
	})
}
