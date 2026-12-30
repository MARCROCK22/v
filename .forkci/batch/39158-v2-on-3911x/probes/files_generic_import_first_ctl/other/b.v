module other

pub struct Crate[T] {
pub:
	k int = 9
	a T
}

pub fn f() int {
	return Crate[int]{ a: 2 }.a
}

pub fn f3() int {
	b := Crate[int]{}
	return b.k
}
