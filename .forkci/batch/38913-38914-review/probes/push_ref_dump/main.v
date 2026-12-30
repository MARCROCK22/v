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
	mut all := [Cnt{
		n: 1
	}, Cnt{
		n: 2
	}]
	mut refs := []&Cnt{}
	for mut s in all {
		refs << dump(s)
	}
	println(refs[1].n)
	all[1].n = 7
	println(refs[1].n)
}
