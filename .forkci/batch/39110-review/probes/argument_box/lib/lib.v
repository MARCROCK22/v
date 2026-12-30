module lib

pub struct Box[T] {
pub:
	name T
}

pub fn f[T](x T) T {
	return Box[T]{ name: x }.name + x
}
