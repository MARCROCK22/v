fn texts[T](x T, l []T) string {
	mut s := '${x}:'
	for v in l {
		s += ' ${v}'
	}
	return s
}

fn run[T](o ?T, l []?T) {
	if o != none {
		println(texts(o, l))
	}
}

fn main() {
	run(?int(3), [?int(3), none])
}
