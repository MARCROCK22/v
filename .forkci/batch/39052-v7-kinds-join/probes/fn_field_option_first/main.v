fn double(n int) string {
	return 'd${n * 2}'
}

struct Holder {
	f ?fn (int) string
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	h := Holder{}
	v, w := h.f or { double }, true
	println(v(2))
	g := id(v)
	println(g(2))
	println(w)
}

fn main() {
	run(1)
	run('s')
}
