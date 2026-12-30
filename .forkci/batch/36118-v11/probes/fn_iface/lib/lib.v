module lib

pub struct Ban {
pub:
	reason string
}

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub interface Any {}

pub fn test[T](i Any, _ T) string {
	return '${i is Bound[fn (b T) T]} ${i !is Bound[fn (b T) T]}'
}
