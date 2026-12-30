module other

pub struct Box[T] {
pub:
	v T
	n [3]int
}

pub fn f() int {
	b := Box[int]{
		v: 1
		n: [1, 2, 4]!
	}
	return b.n[2]
}
