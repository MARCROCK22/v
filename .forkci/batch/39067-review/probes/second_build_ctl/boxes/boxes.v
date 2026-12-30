module boxes

pub struct Box[T] {
pub:
	v T
}

pub fn (b Box[T]) with(x T) Box[T] {
	return Box[T]{
		v: x
	}
}

pub fn (b Box[T]) name() string {
	return 'boxes ${T.name}'
}
