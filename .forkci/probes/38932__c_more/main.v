module main

#include "@VMODROOT/h.h"

struct C.generic {
	n int
}

struct C.unknown {
	n int
}

struct Box[T] {
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

fn id[T](x T) T {
	return x
}

fn by_ref[T](x &T) T {
	return *x
}

fn last[T](xs []T) T {
	return xs[xs.len - 1]
}

fn value[T](m map[string]T, k string) T {
	return m[k] or { panic('none') }
}

fn both[A, B](a A, b B) (B, A) {
	return b, a
}

fn main() {
	x := C.generic{
		n: 3
	}
	u := C.unknown{
		n: 4
	}
	println(id(x).n)
	println(id(u).n)
	println(by_ref(&x).n)
	println(last([x, C.generic{ n: 5 }]).n)
	println(value({
		'a': u
	}, 'a').n)
	println(Box[C.generic]{x}.get().n)
	println(Box[C.unknown]{u}.get().n)
	p, q := both(x, u)
	println('${p.n} ${q.n}')
	println(id[C.generic](x).n)
}
