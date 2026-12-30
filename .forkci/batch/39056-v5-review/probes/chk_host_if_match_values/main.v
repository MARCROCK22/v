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
	f := if h.offset == 3 { h.same[A] } else { h.same[A] }
	println(f(a))
	g := match h.offset {
		3 { h.tagged[A] }
		else { h.tagged[A] }
	}
	println(g(a))
}

fn main() {
	run(1.5)
	run('s')
}
