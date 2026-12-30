module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

struct Item {
	n int = 3
}

pub fn f() string {
	b := Box[Item]{}
	return (b.a.n + b.k).str()
}
