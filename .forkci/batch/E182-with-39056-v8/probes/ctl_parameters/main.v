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

fn run(h Holder[string], p &Holder[string], mut m Holder[string], mut host Host, q &Host) {
	f := h.names[bool]
	println(f(true))
	g := p.names[int]
	println(g(1))
	k := m.names[string]
	println(k('a'))
	t := host.tagged[string]
	println(t('b'))
	u := q.tagged[int]
	println(u(4))
}

fn main() {
	mut b := Holder[string]{'q'}
	mut host := Host{3}
	run(b, &b, mut b, mut host, &host)
}
