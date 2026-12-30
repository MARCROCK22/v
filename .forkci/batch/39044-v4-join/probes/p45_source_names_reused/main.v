struct Counter {
mut:
	n int
}

fn run(mut c Counter) {
	c2, n := c, c.n
	c.n = 8
	d, e := c2, c
	c.n = 9
	println([c2.n, n, d.n, e.n, c.n])
}

fn main() {
	mut c := Counter{
		n: 3
	}
	run(mut c)
}
