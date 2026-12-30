module shapes

pub struct Box[T] {
pub:
	value T
}

pub fn (b Box[T]) owner[U](_ U) string {
	return 'shapes ${T.name} ${U.name}'
}

pub fn here[A](a A) string {
	b := Box[A]{a}
	f := b.owner[string]
	return f('a')
}
