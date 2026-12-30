fn run[T](x T, n int) {
	c := chan []T{cap: n}
	for _ in 0 .. n {
		c <- [x]
	}
	println(c.len)
	println(c.cap)
}

fn main() {
	run(1, 2)
	run('s', 3)
}
