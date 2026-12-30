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

struct Iter {
mut:
	i int
}

fn (mut it Iter) next() ?int {
	if it.i > 1 {
		return none
	}
	it.i++
	return it.i
}

fn main() {
	for x in Iter{} {
		println(show(x) + show(dump(x)))
	}
}
