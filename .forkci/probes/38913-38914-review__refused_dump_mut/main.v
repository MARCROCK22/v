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

fn touch[T](mut v T) {
	v++
}

fn need(s string) {
	println(s)
}

fn same[T](a T, b T) {
}

fn main() {
	mut l := [1]
	for mut n in l {
		touch(mut dump(n))
	}
}
