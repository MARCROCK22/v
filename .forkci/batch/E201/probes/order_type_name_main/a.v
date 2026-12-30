module main

pub struct Item {
pub:
	id int = 1
}

pub struct Box[T] {
pub:
	id int = 1
	v  T
}

pub type Num = Item | int
