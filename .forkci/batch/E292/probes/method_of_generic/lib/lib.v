module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub struct Box[T] {
	value T
}

pub fn (b Box[T]) num() int {
	return T.num()
}
