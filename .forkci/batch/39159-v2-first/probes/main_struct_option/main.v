import value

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
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
