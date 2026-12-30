module tree

pub struct Item {
pub:
	own   u32 = 9
	other u32 = 8
}

pub struct Slot[T] {
pub:
	v T
}

pub fn size[T](s Slot[T]) int {
	return int(sizeof(s.v))
}
