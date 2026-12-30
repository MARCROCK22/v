import value

struct Box[T] {
	k int = 9
	a T
}

fn pick[T](v T) T {
	b := Box[T]{
		a: v
	}
	return b.a
}

fn f() string {
	return pick[int](6).str()
}

fn main() {
	println(f())
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
