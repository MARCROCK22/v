module units

pub type Meters = int
pub type Id = string

pub struct Box[T] {
pub:
	value T
}

pub fn (b Box[T]) get() T {
	return b.value
}

pub fn (b Box[T]) meters() Meters {
	return Meters(4)
}

pub fn (b Box[T]) own_id() Id {
	return Id('own')
}

pub fn name[T](_ T) string {
	return T.name
}

pub fn (b Box[T]) name_of_get() string {
	return name(b.get()) + ' ' + name(b.own_id())
}
