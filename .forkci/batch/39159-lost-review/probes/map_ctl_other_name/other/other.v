module other

pub struct Box[T] {
pub:
	k int = 9
	a T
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
