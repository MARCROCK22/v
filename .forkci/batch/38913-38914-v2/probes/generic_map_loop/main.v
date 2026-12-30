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

fn bump[K, V](mut m map[K]V, by V) {
	for k, mut v in m {
		v += by
		println('${show(k)} ${show(v)} ${v}')
	}
}

fn main() {
	mut m := {
		'a': 1.5
	}
	bump(mut m, 1.0)
	println(m)
}
