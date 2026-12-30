module main

#include "@VMODROOT/h.h"

struct C.generic {
	n int
}

struct Box[T] {
	v T
}

fn id[T](x T) T {
	return x
}

fn some[T](x T) ?T {
	return x
}

fn must[T](x T) !T {
	return x
}

fn apply[T, U](x T, f fn (T) U) U {
	return f(x)
}

fn eq[T](a T, b T) bool {
	return a == b
}

fn main() {
	x := C.generic{
		n: 3
	}
	println((some(x) or { panic('none') }).n)
	println((must(x) or { panic(err) }).n)
	println(apply(x, fn (c C.generic) int {
		return c.n + 1
	}))
	println([x, x].map(id(it))[1].n)
	println(Box[[]C.generic]{[x]}.v.len)
	println(eq(x, C.generic{ n: 3 }))
	println(typeof(id(x)).name)
	println(id(x))
	println('${Box[C.generic]{x}}')
	t := spawn id(x)
	println(t.wait().n)
}
