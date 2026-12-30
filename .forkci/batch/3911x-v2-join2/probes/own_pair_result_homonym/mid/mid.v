module mid

pub struct Box[T] {
pub:
	v T
}

pub struct Item {
pub:
	id int
}

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub fn pair[T](v T) Pair[T, Item] {
	return Pair[T, Item]{
		a: v
		b: Item{
			id: 4
		}
	}
}
