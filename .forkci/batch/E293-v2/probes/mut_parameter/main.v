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

fn use(mut c Counter) string {
	p := &c
	f := p.plus
	return f(1)
}

fn main() {
	mut c := Counter{4}
	println(use(mut c))
}
