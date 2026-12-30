struct Counter {
mut:
	n int
}

fn run(mut c Counter) {
	step, old := 1, c
	a, b, d := c, 5, c
	_, e := 1, c
	n, f := c.n, c
	c.n += step
	println([old.n, a.n, b, d.n, e.n, n, f.n, c.n])
}

fn (mut c Counter) take() (int, int) {
	old, step := c, 2
	c.n += step
	return old.n, c.n
}

fn main() {
	mut c := Counter{
		n: 3
	}
	run(mut c)
	x, y := c.take()
	println('${x} ${y}')
}
