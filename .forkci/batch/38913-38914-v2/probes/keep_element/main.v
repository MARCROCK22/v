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
		refs << keep(s)
	}
	all[0].n = 9
	println(refs[0].n)
	mut c := Cnt{
		n: 1
	}
	println(run(mut c))
	println(c.n)
}

fn run(mut c Cnt) int {
	mut r := keep(c)
	r.n = 6
	return c.n
}
