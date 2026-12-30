module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

struct G[T] {
	b Box[T]
}

pub fn f() string {
	return G[int]{}.b.k.str()
}
