struct Counter {
	n int
}

fn (c Counter) plus(x int) string {
	return 'plus ${c.n + x}'
}

fn (c &Counter) minus(x int) string {
	return 'minus ${c.n - x}'
}

fn (mut c Counter) add(x int) string {
	unsafe {
		*c = Counter{c.n + x}
	}
	return 'add ${c.n}'
}

fn main() {
	a := Counter{1}
	b := Counter{2}
	mut p := &a
	f := p.plus
	p = &b
	g := p.plus
	println(f(0))
	println(g(0))
}
