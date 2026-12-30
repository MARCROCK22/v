struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

fn (h &Host) by_ref[T](x T) string {
	return '${h.offset}&${x}'
}

fn (mut h Host) add[T](xs []T) int {
	h.offset += xs.len
	return h.offset
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

fn run[A](h Holder[A], p &Holder[A], mut m Holder[A], host Host, a A) {
	f := h.names[bool]
	println(f(true))
	g := p.names[A]
	println(g(a))
	k := m.names[A]
	println(k(a))
	t := host.tagged[A]
	println(t(a))
}

fn main() {
	mut a := Holder[int]{1}
	run(a, &a, mut a, Host{2}, 5)
	mut b := Holder[string]{'q'}
	run(b, &b, mut b, Host{3}, 'z')
}
