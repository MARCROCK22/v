module other

pub struct Box[T] {
pub:
	a T
}

pub fn f() int {
	return Box[int]{ a: 1 }.a
}

pub fn make[T](v T) Box[T] {
	return Box[T]{ a: v }
}

pub struct Hold[T] {
pub:
	b    Box[T]
	list []Box[T]
}

pub fn hold[T](v T) Hold[T] {
	return Hold[T]{ b: Box[T]{ a: v }, list: [Box[T]{ a: v }] }
}
