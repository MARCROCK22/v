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

fn apply(f fn (int) string) string {
	return f(5)
}

fn main() {
	c := Counter{3}
	p := &c
	println(apply(p.plus))
}
