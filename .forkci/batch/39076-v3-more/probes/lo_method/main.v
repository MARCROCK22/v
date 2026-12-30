struct Sink {}

fn (s Sink) both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn run[T](o ?T, l []?T) {
	s := Sink{}
	if o != none {
		println(s.both(o, l))
	}
}

fn main() {
	run(?int(3), [?int(1), none])
}
