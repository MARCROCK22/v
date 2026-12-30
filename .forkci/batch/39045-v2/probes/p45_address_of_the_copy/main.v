struct Counter {
mut:
	n int
}

fn run(mut c Counter) &Counter {
	mut old, step := c, 1
	c.n += step
	p := &old
	old.n += 100
	return p
}

fn main() {
	mut c := Counter{
		n: 3
	}
	p := run(mut c)
	println(p.n)
	println(c.n)
}
