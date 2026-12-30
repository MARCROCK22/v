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

struct Box[T] {
	v T
}

struct Ref[T] {
	p &T
}

fn (b Box[T]) name() string {
	return T.name
}

fn (b Ref[T]) name() string {
	return T.name
}

fn main() {
	mut all := [Cnt{
		n: 1
	}, Cnt{
		n: 2
	}]
	for mut s in all {
		b := Box{
			v: s
		}
		r := Ref{
			p: &s
		}
		h := &Box{
			v: s
		}
		println('${b.name()} ${r.name()} ${h.name()} ${b.v.n} ${r.p.n}')
	}
	mut refs := [&Cnt{}]
	for mut s in refs {
		b := Box{
			v: s
		}
		println(b.name())
	}
}
