module value

pub struct Item {
pub:
	id int = 2
}

pub struct Box[T] {
pub:
	id int = 2
	v  T
}

pub type Num = Item | int
