module boxes

pub struct Holder[T] {
pub mut:
	value T
}

pub type Boxed[T] = Holder[T]

pub fn make() Boxed[string] {
	return Boxed[string]{
		value: 'boxes'
	}
}
