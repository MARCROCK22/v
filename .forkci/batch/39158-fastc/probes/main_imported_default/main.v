import maker

struct Box[T] {
	k int = 9
	a T
}

struct D {
	b Box[int] = Box[int]{
		a: 6
	}
}

fn f() string {
	return D{}.b.a.str()
}

fn main() {
	println(f())
	println(maker.get().v)
}
