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

fn (mut c Cnt) add() &Cnt {
	c.n++
	return dump(c)
}

fn main() {
	mut c := Cnt{}
	c.add()
	r := c.add()
	println(r.n)
	println(c.n)
}
