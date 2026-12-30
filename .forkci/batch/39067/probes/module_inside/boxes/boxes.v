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
	return T.name
}

pub fn (b Box[T]) get() T {
	return b.v
}

pub fn (b Box[T]) kind[U](u U) string {
	return '${T.name},${U.name},${u}'
}

pub fn make[T](x T) string {
	return Box{
		v: x
	}.name()
}
