module lib

pub type Tag = string
pub type Size = i64

pub struct Box[T] {
pub:
	value T
	size  Size = Size(7)
}

pub fn (b Box[T]) get() T { return b.value }
pub fn (b Box[T]) len() Size { return b.size }
pub fn (b Box[T]) names[U](u U) string { return '${T.name},${U.name}' }
pub fn (b Box[T]) own() string { return b.names(b.size) + ' ' + b.names(b.len()) + ' ' + b.names(b.get()) + ' ' + b.names(b.value) }
pub fn name[U](u U) string { return U.name }
pub fn mk[U](u U) Box[U] { return Box[U]{ value: u } }
pub fn id[U](u U) U { return u }
