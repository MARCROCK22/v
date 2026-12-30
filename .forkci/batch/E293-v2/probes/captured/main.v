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
	c := Counter{3}
	p := &c
	f := fn [p] (x int) string {
		g := p.plus
		return g(x)
	}
	println(f(4))
}
