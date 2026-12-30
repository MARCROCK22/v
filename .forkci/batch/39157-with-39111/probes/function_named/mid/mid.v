module mid

pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b fn (Box[T]) int = unsafe { nil }
}
