module shapes

pub struct Box[T] {
pub:
	value T
}

pub fn (b Box[T]) owner[U](_ U) string {
	return 'shapes ${T.name} ${U.name}'
}

pub fn value_of[X](x X) string {
	return x.owner[string]('a')
}
