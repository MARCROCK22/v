module things

pub struct Box[T] {
pub:
	value T
}

pub struct Item {
pub:
	size int = Box{
		value: 4
	}.value
}
