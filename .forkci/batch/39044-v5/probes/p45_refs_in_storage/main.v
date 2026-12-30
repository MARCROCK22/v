struct Counter {
mut:
	n int
}

struct Slot {
	at voidptr
}

fn param(mut p &Counter) int {
	old, step := p, 1
	p.n += step
	same, _ := (p), 1
	p.n += step
	return old.n * 100 + same.n
}

fn kept(mut slots []Slot) int {
	mut p := &Counter{
		n: 3
	}
	slots << Slot{
		at: voidptr(&p)
	}
	old, step := p, 1
	p.n += step
	return old.n
}

fn main() {
	mut c := &Counter{
		n: 3
	}
	println(param(mut c))
	mut slots := []Slot{}
	println(kept(mut slots))
	f := fn [mut c] () int {
		old, step := c, 1
		c.n += step
		return old.n
	}
	println(f())
	mut refs := [c]
	for mut r in refs {
		old, step := r, 1
		r.n += step
		println(old.n)
	}
	println(slots.len)
}
