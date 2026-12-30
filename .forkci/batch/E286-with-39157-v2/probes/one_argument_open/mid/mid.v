module mid

pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Pair[string, T]
}

pub struct Pair[A, B] {
pub:
	a A
	b B
}
