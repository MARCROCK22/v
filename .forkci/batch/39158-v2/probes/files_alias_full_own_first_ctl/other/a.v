module other

pub struct Crate[T] {
pub:
	k int = 9
	a T
}

pub fn f() int {
	return Crate[int]{ k: 1, a: 2 }.a
}

pub fn f2(b Crate[int]) int {
	return b.a + b.k
}

pub fn f3() int {
	return f2(Crate[int]{ k: 1, a: 5 })
}
