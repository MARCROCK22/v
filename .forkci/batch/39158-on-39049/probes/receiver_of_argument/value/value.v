module value

pub struct Box[T] {
pub:
	z f64 = 0.5
	v T
}

pub fn take(b Box[int]) int {
	return b.v
}
