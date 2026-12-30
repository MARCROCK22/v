module value

pub struct Node[T] {
pub mut:
	v    T
	next ?&Node[T]
}
