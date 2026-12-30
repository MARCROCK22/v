struct Cnt {
mut:
	n int
}

struct Holder {
	c &Cnt
}

interface Named {
	get() int
}

fn (c Cnt) get() int {
	return c.n
}

fn (mut c Cnt) inc() {
	c.n++
}

fn show[T](x T) string {
	return T.name
}

fn keep[T](x &T) &T {
	return unsafe { x }
}

fn name_ref[T](_ &T) string {
	return T.name
}

fn read(n Named) int {
	return n.get()
}

fn main() {
	mut c := &Cnt{
		n: 1
	}
	mut q := dump(c)
	q.n = 5
	println(c.n)
	mut refs := [c]
	for mut r in refs {
		mut z := dump(r)
		z.n++
		println(show(dump(r)))
	}
	println(c.n)
}
