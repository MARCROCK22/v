module other

pub type Num = int | string

pub struct Box[T] {
pub:
	v T
	n Num
}

pub fn f() int {
	b := Box[int]{
		v: 1
		n: 2
	}
	return if b.n is int { 1 } else { 0 }
}
