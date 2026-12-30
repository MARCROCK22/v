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

pub fn table() int {
	b := Box[map[string]Box[int]]{
		a: {
			'k': Box[int]{
				a: 5
			}
		}
	}
	return b.a['k'].a
}

pub fn twice[T](v T) T {
	return Box[Box[T]]{
		a: Box[T]{
			a: v
		}
	}.a.a
}
