module value

pub type Num = string | int

pub struct Box[T] {
pub:
	v T
	n Num
}

pub fn get() Box[int] {
	return Box[int]{
		v: 6
		n: 'text'
	}
}
