module other

pub enum Size {
	small
	big
}

pub struct Crate[T] {
pub:
	v T
	n Size
}

pub fn f() int {
	b := Crate[int]{
		v: 1
		n: .big
	}
	return int(b.n)
}
