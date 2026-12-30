module mid

pub struct Crate[T] {
pub:
	k int = 1
	v T
}

pub struct H[T] {
pub:
	b Crate[T]
}
