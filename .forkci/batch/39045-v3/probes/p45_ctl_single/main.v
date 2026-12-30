struct Counter {
mut:
	n int
}

fn run(mut c Counter) {
	old := c
	step := 1
	c.n += step
	println(old.n)
	n, m := c.n, c.n + 1
	println(n + m)
}

fn main() {
	mut c := Counter{
		n: 3
	}
	run(mut c)
	mut nums := [1, 2]
	for mut x in nums {
		a := x
		b := 1
		x = 7
		println(a + b)
	}
}
