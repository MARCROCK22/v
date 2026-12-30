module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

fn (b Box[T]) get() T {
	return b.a
}

pub fn f() string {
	return Box[int]{ a: 4 }.get().str()
}
