module deep

pub struct Item {
pub:
	name string = 'deep'
}

pub struct G[T] {
pub mut:
	t T
	l []Item = []Item{len: 2}
}
