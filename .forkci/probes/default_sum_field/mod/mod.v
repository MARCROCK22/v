module mod

pub struct First {
pub:
	n int = 7
}

pub struct Second {}

pub type Mine = First | Second

pub struct Rec {
pub:
	r Mine = Mine{}
}

pub struct Inner[T] {
pub:
	v T
	k int = 5
}

pub struct Box[T] {
pub:
	b Inner[T] = Inner[T]{}
}
