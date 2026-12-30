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

struct Keep {
	f fn (int) string = unsafe { nil }
}

fn main() {
	c := Counter{3}
	p := &c
	k := Keep{p.plus}
	fs := [p.plus]
	println(k.f(1))
	println(fs[0](2))
}
