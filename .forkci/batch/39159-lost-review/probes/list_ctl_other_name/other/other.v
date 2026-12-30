module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn list() int {
	b := Box[[]Box[int]]{
		a: [Box[int]{
			a: 3
		}]
	}
	return b.a[0].a + b.a[0].k
}
