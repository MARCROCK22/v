fn both[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

struct Pair[T] {
	o ?T
	l []?T
}

fn (p Pair[T]) run() {
	if p.o != none {
		println(both(p.o, p.l))
	}
}

fn main() {
	p := Pair[int]{
		o: 3
		l: [?int(1), none]
	}
	p.run()
}
