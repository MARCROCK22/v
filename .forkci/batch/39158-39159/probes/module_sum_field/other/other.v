module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

struct H {
	b Box[int]
}

pub fn f() string {
	return H{}.b.k.str()
}
