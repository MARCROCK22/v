module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() string {
	l := []Box[int]{len: 2}
	return (l[1].k + l.len).str()
}
