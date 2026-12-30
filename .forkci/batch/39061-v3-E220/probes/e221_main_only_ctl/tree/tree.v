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
