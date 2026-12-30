struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

fn (h Host) same[T](x T) T {
	return x
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

fn (h Host) many[T](x T) []T {
	return [x, x]
}

fn (h Host) maybe[T](x T, ok bool) ?T {
	return if ok { x } else { none }
}

fn (h &Host) kind[T]() string {
	return T.name
}

fn run[A](a A) {
	h := Host{3}
	p := &h
	fs := [p.kind[A], p.kind[int]]
	for f in fs {
		println(f())
	}
	gs := [h.same[A], h.same[A]]
	println(gs[1](a))
}

fn main() {
	run(1.5)
	run('s')
}
