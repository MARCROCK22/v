module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

fn take(b Box[int]) int {
	return b.a + b.k
}

pub fn f() string {
	return take(Box[int]{ a: 1 }).str()
}
