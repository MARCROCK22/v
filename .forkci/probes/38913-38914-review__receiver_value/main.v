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

fn copy_of[T](x T) T {
	return x
}

fn (mut c Cnt) twin() Cnt {
	mut d := copy_of(c)
	d.n = 9
	return d
}

fn main() {
	mut c := Cnt{
		n: 1
	}
	println(c.twin().n)
	println(c.n)
}
