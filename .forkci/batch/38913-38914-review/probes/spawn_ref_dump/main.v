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

fn take(c &Cnt) int {
	return c.n
}

fn run(mut c Cnt) {
	t := spawn take(dump(c))
	println(t.wait())
}

fn main() {
	mut c := Cnt{
		n: 4
	}
	run(mut c)
}
