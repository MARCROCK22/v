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

fn touch[T](mut v T) string {
	v.n++
	return T.name
}

fn every[T](mut all []T) {
	for mut m in all {
		touch(mut m)
		println(show(m))
	}
	for i, mut m in all {
		touch(mut m)
		println('${i} ${show(m)}')
	}
}

fn main() {
	mut vals := [Cnt{}]
	every(mut vals)
	println(vals[0].n)
	mut refs := [&Cnt{}]
	every(mut refs)
	println(refs[0].n)
}
