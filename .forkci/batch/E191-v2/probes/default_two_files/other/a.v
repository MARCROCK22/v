module other

pub enum Size {
	red
	big
}

pub struct Box[T] {
pub:
	v T
	n Size = .big
}

pub fn f() int {
	b := Box[int]{
		v: 1
	}
	return int(b.n)
}
