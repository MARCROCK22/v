import maker

struct Box[T] {
	k int = 9
	a T
}

fn o() ?Box[int] {
	return Box[int]{
		a: 8
	}
}

fn f() string {
	b := o() or { return 'none' }
	return b.a.str()
}

fn main() {
	println(f())
	println(maker.get().v)
}
