module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

fn pick[T](v T) T {
	b := Box[T]{
		a: v
	}
	return b.a
}

pub fn f() string {
	return pick[int](6).str()
}
