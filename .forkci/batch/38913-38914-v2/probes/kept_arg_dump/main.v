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

struct Reg {
mut:
	refs []&Cnt
}

fn (mut r Reg) add(c &Cnt) {
	r.refs << c
}

fn main() {
	mut all := [Cnt{
		n: 1
	}, Cnt{
		n: 2
	}]
	mut r := Reg{}
	for mut s in all {
		r.add(dump(s))
	}
	all[1].n = 7
	println(r.refs[1].n)
}
