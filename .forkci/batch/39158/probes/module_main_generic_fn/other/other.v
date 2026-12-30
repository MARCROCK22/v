module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

fn make[T](v T) Box[T] {
	return Box[T]{
		a: v
	}
}

pub fn f() string {
	return (make[int](5).a + make[int](5).k).str()
}
