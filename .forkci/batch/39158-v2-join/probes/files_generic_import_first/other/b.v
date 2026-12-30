module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() int {
	return Box[int]{ a: 2 }.a
}

pub fn f3() int {
	b := Box[int]{}
	return b.k
}
