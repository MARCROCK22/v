import maker

struct Box[T] {
	k int = 9
	a T
}

const fixed = Box[int]{
	a: 7
}

fn f() string {
	return fixed.a.str()
}

fn main() {
	println(f())
	println(maker.get().v)
}
