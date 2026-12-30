module other

pub enum Size {
	small
	big
}

pub struct Box[T] {
pub:
	v T
	n Size
}

pub fn f() int {
	b := Box[int]{
		v: 1
		n: .big
	}
	return int(b.n)
}
