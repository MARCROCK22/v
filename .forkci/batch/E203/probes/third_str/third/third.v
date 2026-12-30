module third

pub struct Box[T] {
pub:
	v T
}

pub fn (b Box[T]) str() string {
	return 'third ${b.v}'
}
