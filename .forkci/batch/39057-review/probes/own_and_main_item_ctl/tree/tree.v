module tree

pub struct Item {
pub:
	own int = 9
}

pub type Slot[T] = T | int

pub fn first[T](s Slot[T]) string {
	if s is T {
		return 'value'
	}
	return 'int'
}

pub fn is_value[T](s Slot[T]) bool {
	return s is T
}

pub fn make[T](v T) Slot[T] {
	return Slot[T](v)
}
