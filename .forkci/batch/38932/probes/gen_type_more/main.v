@[generated]
module main

struct generic {
	n int
}

struct unknown {
	n int
}

struct Box[T] {
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

fn make(n int) generic {
	return generic{
		n: n
	}
}

fn take(x generic) int {
	return x.n
}

fn (g generic) twice() int {
	return g.n * 2
}

fn id[T](x T) T {
	return x
}

fn last[T](xs []T) T {
	return xs[xs.len - 1]
}

fn main() {
	println(make(1).n)
	println(id(make(2)).n)
	println(take(id(make(3))))
	println(id(unknown{4}).n)
	println(Box[generic]{make(5)}.get().n)
	println(last([make(6)]).n)
	println(make(7).twice())
	println(id(make(8)).twice())
}
