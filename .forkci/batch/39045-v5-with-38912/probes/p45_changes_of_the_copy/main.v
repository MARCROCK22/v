struct Counter {
mut:
	n int
}

fn run(mut c Counter) {
	mut old, step := c, 1
	old.n = 100
	println(c.n + step)
}

fn main() {
	mut c := Counter{
		n: 3
	}
	run(mut c)
	println(c.n)
}
