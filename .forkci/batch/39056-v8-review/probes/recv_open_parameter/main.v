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

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn run[X](x X) {
	f := x.names[int]
	println(f(1))
	println(x.names[int](1))
}

fn tag[X, A](x X, a A) {
	f := x.tagged[A]
	println(f(a))
}

fn main() {
	run(Holder[string]{'q'})
	run(&Holder[bool]{true})
	tag(Host{4}, 1.5)
}
