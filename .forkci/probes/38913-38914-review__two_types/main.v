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

fn same[T](a T, b T) string {
	return T.name
}

fn main() {
	mut l := [1, 2]
	for mut x in l {
		println(same(x, 5) + same(5, x) + same(x, dump(x)))
	}
	mut all := [Cnt{
		n: 1
	}, Cnt{
		n: 2
	}]
	for mut s in all {
		println(same(s, Cnt{}) + same(Cnt{}, s))
	}
}
