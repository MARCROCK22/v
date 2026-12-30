module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() string {
	b := Box[Box[int]]{}
	return (b.k + b.a.k).str()
}
