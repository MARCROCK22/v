module other

pub enum Size {
	red
	big
}

pub struct Crate[T] {
pub:
	v T
	n Size = .big
}

pub fn f() int {
	b := Crate[int]{
		v: 1
	}
	return int(b.n)
}
