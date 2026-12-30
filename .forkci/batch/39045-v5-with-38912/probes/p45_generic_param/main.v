struct Counter {
mut:
	n int
}

fn run[T](mut c T) T {
	old, _ := c, 1
	c.n++
	return old
}

fn main() {
	mut c := Counter{
		n: 3
	}
	println(run(mut c).n)
	println(c.n)
}
