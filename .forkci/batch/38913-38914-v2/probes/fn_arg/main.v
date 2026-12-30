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

fn apply[T, R](x T, f fn (T) R) R {
	return f(x)
}

fn main() {
	mut all := [Cnt{
		n: 1
	}, Cnt{
		n: 2
	}]
	for mut s in all {
		println(apply(s, fn (c Cnt) int {
			return c.n
		}))
		println(apply(dump(s), fn (c Cnt) string {
			return '${c.n}'
		}))
	}
}
