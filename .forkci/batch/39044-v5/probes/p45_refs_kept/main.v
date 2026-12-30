struct Counter {
mut:
	n int
}

fn slot(mut p &Counter) int {
	old, step := p, 1
	p.n += step
	return old.n
}

fn plain(c &Counter) &Counter {
	p, _ := unsafe { c }, 1
	return p
}

fn address(mut c Counter) int {
	p, step := &c, 1
	c.n += step
	return p.n
}

fn main() {
	mut c := &Counter{
		n: 3
	}
	println(slot(mut c))
	q := plain(c)
	c.n = 20
	println(q.n)
	mut v := Counter{
		n: 5
	}
	println(address(mut v))
	mut refs := [c]
	for mut r in refs {
		p, step := r, 1
		r.n += step
		println(p.n)
	}
	a, b := c, 1
	c.n += b
	println(a.n)
}
