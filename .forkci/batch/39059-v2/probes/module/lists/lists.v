module lists

pub struct Holder[T] {
	item T
}

pub fn (h Holder[T]) count[U](list ...U) string {
	return '${T.name} ${U.name} ${list.len}'
}
