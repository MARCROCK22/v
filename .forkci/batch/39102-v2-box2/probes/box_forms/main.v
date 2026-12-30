@[generated]
module main

struct generic {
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

fn wrap[T](x T) Box[T] {
	return Box[T]{
		v: x
	}
}

fn unwrap[T](b Box[T]) T {
	return b.v
}

fn main() {
	println(Box[generic]{make(1)}.v.n)
	println(wrap(make(2)).v.n)
	println(unwrap(wrap(make(3))).n)
	println(wrap(make(4)).get().n)
	println(wrap([make(5)]).v.len)
	println([wrap(make(6))].len)
	b := Box{
		v: make(7)
	}
	println(b.v.n)
}
