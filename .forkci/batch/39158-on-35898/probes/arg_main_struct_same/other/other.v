module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() int {
	return Box[int]{ a: 2 }.a + Box[int]{}.k
}

pub struct Holder[T] {
pub mut:
	v T
}

pub fn same[T](v T) T {
	w := v
	return w
}

pub fn wrap[T](v T) Box[T] {
	return Box[T]{
		a: v
	}
}

pub fn list[T](v T) []T {
	mut l := []T{}
	l << v
	return l
}

pub fn zero[T]() T {
	return T{}
}
