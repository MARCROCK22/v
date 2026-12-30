module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() string {
	return (Box[int]{ a: 1 } == Box[int]{ a: 1 }).str()
}
