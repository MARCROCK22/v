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

fn make() fn (int) string {
	c := Counter{20}
	p := &c
	return p.plus
}

fn main() {
	f := make()
	g := make()
	println(f(1))
	println(g(2))
}
