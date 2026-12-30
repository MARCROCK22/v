module shapes

pub struct Box[T] {
pub:
	value T
}

pub fn (b Box[T]) owner[U](_ U) string {
	return 'shapes ${T.name} ${U.name}'
}

pub struct Wrap[T] {
	Box[T]
pub:
	n int
}

pub fn here[A](a A) string {
	b := Wrap[A]{
		n: 1
	}
	f := b.owner[string]
	return f('a')
}
