module mid

pub struct Box[T] {
pub:
	k int = 1
	v T
}

pub struct H[T] {
pub:
	b Box[T]
}
