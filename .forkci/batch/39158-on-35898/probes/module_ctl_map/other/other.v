module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() string {
	m := {
		'x': Box[int]{
			a: 3
		}
	}
	return m['x'].a.str()
}
