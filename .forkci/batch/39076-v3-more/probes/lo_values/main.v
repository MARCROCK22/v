fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn run[T](o ?T) {
	mut l := []T{}
	l << T(4)
	if o != none {
		println(both(o, l))
	}
}

fn main() {
	run(?int(3))
}
