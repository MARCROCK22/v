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

const shared_host = Host{
	offset: 7
}

fn run[A](a A) {
	h := Host{3}
	f := h.tagged[A]
	println(f(a))
	g := h.by_ref[A]
	println(g(a))
	p := &Host{4}
	k := p.tagged[[]A]
	println(k([a, a]))
	c := shared_host.tagged[A]
	println(c(a))
	m := h.first[A]
	println(m([a, a]))
}

fn main() {
	run(1.5)
	run('s')
}
