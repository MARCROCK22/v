module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() int {
	return Box[int]{ k: 1, a: 2 }.a
}

pub fn f2(b Box[int]) int {
	return b.a + b.k
}

pub fn f3() int {
	return f2(Box[int]{ k: 1, a: 5 })
}
