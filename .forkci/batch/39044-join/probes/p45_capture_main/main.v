struct Counter {
mut:
	n int
}

fn main() {
	mut c := Counter{
		n: 3
	}
	f := fn [mut c] () int {
		old, step := c, 1
		c.n += step
		return old.n * 10 + c.n
	}
	println(f())
	println(f())
	mut a := [1, 2]
	for mut x in a {
		g := fn [mut x] () int {
			old, step := x, 4
			x += step
			return old * 10 + x
		}
		println(g())
	}
}
