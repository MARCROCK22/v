struct Counter {
mut:
	n int
}

fn run(mut c Counter) {
	mut old := Counter{}
	mut step := 0
	old, step = c, 1
	c.n += step
	println(old.n)
}

fn swap(mut a Counter, mut b Counter) {
	a, b = b, a
}

fn main() {
	mut c := Counter{
		n: 3
	}
	run(mut c)
	mut d := Counter{
		n: 8
	}
	swap(mut c, mut d)
	println(c.n)
	println(d.n)
	mut nums := [1, 2]
	mut a, mut b := 0, 0
	for mut x in nums {
		a, b = x, 1
		x = 9
		println(a + b)
	}
}
