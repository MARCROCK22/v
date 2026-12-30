struct Counter {
mut:
	n int
}

type Ref = &Counter

fn main() {
	mut c := &Counter{
		n: 3
	}
	mut refs := [unsafe { Ref(c) }]
	for mut r in refs {
		old, step := r, 1
		c.n += step
		println(old.n)
	}
	for i, mut r in refs {
		old, step := r, i + 1
		c.n += step
		println(old.n)
	}
}
