module boxes

pub struct Holder[T] {
pub mut:
	value T
}

pub fn (h Holder[T]) kind[U]() string {
	return '${T.name},${U.name}'
}

pub type Boxed[T] = Holder[T]

pub struct Shelf {
pub:
	box Boxed[string]
}

pub fn make() Boxed[string] {
	return Boxed[string]{}
}
