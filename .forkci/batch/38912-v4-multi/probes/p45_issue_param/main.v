struct Counter {
mut:
	n int
}

fn run(mut c Counter) {
	old, step := c, 1
	c.n += step
	println(old.n)
}

fn main() {
	mut c := Counter{
		n: 3
	}
	run(mut c)
	println(c.n)
}
